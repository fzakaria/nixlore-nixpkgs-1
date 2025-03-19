From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-24.11] buildNpmPackage: support finalAttrs through lib.extendMkDerivation
Date: Wed, 19 Mar 2025 03:41:10 +0000
Message-ID: <391165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391165
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A most diligent backport to release-24.11 has been undertaken by human hands, prompted by a most considerate remark in #390099.

Before it is ushered into the fold, let us ensure that it is indeed a fitting addition to this release. Even those not bestowed with the power to commit may, upon discerning any unseemly aspects, offer their observations in earnest.

The most recent commit has been most judiciously cherry-picked, serving as a fine exemplar for consideration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391165
base-commit: 7fc6da2600da4464ca35c7a2c293b69cfaf8829d
