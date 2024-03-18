From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage/fetch-npm-deps: support pnpm-lock.yaml files
Date: Mon, 18 Mar 2024 09:04:00 +0000
Message-ID: <296849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296849
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to build [this project](https://github.com/bash-lsp/bash-language-server) using `buildNpmPackage` with an `npmDepsHash`. I noticed it doesn't track a `package-lock.json`, but it tracks a `pnpm-lock.yaml` file, which seems to be of the same concept. It would have been ideal if this was supported seemlesly out of the box - without the user having to look up whether upstream uses this or the other file.

cc @lilyinstarlight .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296849
