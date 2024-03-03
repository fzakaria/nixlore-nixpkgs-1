From: "Hakim-CS" <Hakim-CS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistency in Package Naming Rules Regarding Version Attribute
Date: Sun, 03 Mar 2024 18:39:10 +0000
Message-ID: <293064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293064
X-GitHub-Login: Hakim-CS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue Description:

The current package naming rules stipulate that "The version attribute must start with a digit." However, a significant number of packages deviate from this guideline. Many of these packages have a version starting with "unstable-". There have been instances where I was instructed to change a version starting with a digit to one starting with "unstable-".

This inconsistency raises the question of whether common practice is incorrect or if the documentation itself needs clarification.

Proposed Solution:

I propose adjusting the documentation to align with common practice. Versions should either begin with a number or with the string "unstable-" followed by a YYYY-MM-DD date. This adjustment would provide clarity and consistency for package versioning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293064
