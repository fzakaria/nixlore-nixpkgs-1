From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell doesn't play nice with fish_update_completions
Date: Fri, 15 Mar 2024 03:14:52 +0000
Message-ID: <296053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296053
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fish_update_completions creates permanent global completions (user-wide) from all currently accessible manpages, including those from programs installed via nix-shell.

ideally fish completions would be generated at build time, or at least in a way more in line with the declarative nature of nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296053
