From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 09:12:25 +0000
Message-ID: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #321916 `go_1_23` was added and exported through `all-packages.nix` for Darwin, but not for non-Darwin systems.

Not sure this is an oversight or intentional.

@kalbasit @katexochen @Mic92 @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343923
