From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: do not resolve Flake
Date: Mon, 07 Jul 2025 18:20:45 +0000
Message-ID: <422971.c3046135094@nixpkgs.nixlore.dev>
In-Reply-To: <422971@nixpkgs.nixlore.dev>
References: <422971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422971#issuecomment-3046135094
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Pseudo regex:
(sudo)? nix run github:thiagokokada/nixpkgs/fix-422940#nixos-rebuild-ng -- (build|switch)
```

worked fine for me both from within a `mktemp -d` folder as well as the folder containing my config files (read: `flake.nix` entrypoint).
