From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] chore: fix missing field type
Date: Mon, 07 Apr 2025 20:45:26 +0000
Message-ID: <396914.patch.3b83c962a691@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/3b83c962a6911c5d266d1c8a591fdb8f10172477
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/09_unreproducible_package.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
index b554f6f48ef9..deffa3ced154 100644
--- a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
+++ b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
@@ -114,6 +114,7 @@ body:
       description: "Add any other context about the problem here."
     validations:
       required: false
+  - type: "textarea"
     id: "maintainers"
     attributes:
       label: "Notify maintainers"
