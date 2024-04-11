From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Thu, 11 Apr 2024 13:51:24 +0000
Message-ID: <303365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode-extensions:

1. Document the criteria I have been using to review vscode extensions.

2. Avoid to keep adding new extensions with new parameters at the global index, because these parameters don't get removed whenever the extension gets updated/removed. It is extra work to do that kind of checking and it also gets messy as the number of packages grow. Doing this facilitates upkeep and avoids trivial feedback on reviews.

CC @deviant @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/303365
base-commit: e2ce6703871b62a77f5939d5967833b43c928ed0
