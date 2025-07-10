From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/build: be clearer about what is being built
Date: Thu, 10 Jul 2025 21:32:34 +0000
Message-ID: <424160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424160
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People could get the false impression from, e.g., `PR / Build / aarch64-linux` that this workflow builds the packages changed in the current PR. If a committer had this misunderstanding, it could pair poorly with the "enable auto-merge" button, once that's enabled (i.e. they could think, wrongly, that the PR will not be merged unless the packages it changes build).

Definitely open to suggestions for the contents of the `desc` fields, especially if they would make them shorter!

Tested on my fork.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424160
base-commit: 727a7c53781ea6d0ba3d199461988265882a6dd5
