/*
  Warnings:

  - The values [OTHER] on the enum `ComplaintType` will be removed. If these variants are still used in the database, this will fail.

*/
-- AlterEnum
BEGIN;
CREATE TYPE "ComplaintType_new" AS ENUM ('HARASSMENT', 'SUICIDE_OR_SELF_INJURY', 'VIOLENCE_OR_DANGEROUS_ORGANIZATIONS', 'NUDITY_OR_SEXUAL_ACTIVITY', 'SELLING_OR_PROMOTING_OF_RESTRICTED_ITEMS', 'SCAM_OR_FRAUD', 'GENERAL_STUDENT_CONCERN');
ALTER TABLE "public"."complaint" ALTER COLUMN "complaint_type" DROP DEFAULT;
ALTER TABLE "complaint" ALTER COLUMN "complaint_type" TYPE "ComplaintType_new" USING ("complaint_type"::text::"ComplaintType_new");
ALTER TYPE "ComplaintType" RENAME TO "ComplaintType_old";
ALTER TYPE "ComplaintType_new" RENAME TO "ComplaintType";
DROP TYPE "public"."ComplaintType_old";
ALTER TABLE "complaint" ALTER COLUMN "complaint_type" SET DEFAULT 'GENERAL_STUDENT_CONCERN';
COMMIT;

-- AlterTable
ALTER TABLE "complaint" ALTER COLUMN "complaint_type" SET DEFAULT 'GENERAL_STUDENT_CONCERN';
