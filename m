From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatic `finalAttrs` pattern migration
Date: Tue, 05 Mar 2024 08:47:55 +0000
Message-ID: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently wrote [a tool](https://sr.ht/~fgaz/nixpkgs-error-guided-refactor/) that automatically performs a migration to the `finalAttrs` pattern (#119942), and I believe it is now [robust enough](https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1983193755) to be let loose on nixpkgs.
However this is the first large treewide change I'm performing, so I'm not 100% sure how to proceed. Some questions:

* Is this desirable at all?
* Should I perform the migration in steps or all at once?
* One big commit or one commit per package?
* Do we review all changes or only a sample?
* @infinisil you are working on the by-name migration (#258650). Do you think this could interfere? Should I wait until your migration is complete?

cc @drupol who was interested in this

Example run of the tool on pkgs/applications and pkgs/by-name: https://github.com/fgaz/nixpkgs/commits/finalattrs-test-8/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293452
