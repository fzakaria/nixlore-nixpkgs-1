From: "goodylove" <goodylove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Mon, 07 Apr 2025 23:50:54 +0000
Message-ID: <396950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950
X-GitHub-Login: goodylove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description
This PR updates the icestudio package to the latest unstable commit from the Nixpkgs repository. The following changes were made:

Updated the source: The src.rev was replaced with the latest commit SHA hash to ensure the package reflects      the most recent unstable version of icestudio.

 Build verification: The package was built locally using nix-build -A icestudio to ensure that the update doesn't  break the build.

 Added update script: To facilitate future updates, an updateScript using the unstableGitUpdater function was added to the package definition. This script will help to automatically fetch the latest commit in the future.

 Updated maintainers: The meta.maintainers field was modified to include the correct maintainers, appending the ngi team members as required by the guidelines.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396950
base-commit: 72cb67dce2db37196b5a8836a7e2be1b5cfc223f
