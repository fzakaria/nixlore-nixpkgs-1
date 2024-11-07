From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 07 Nov 2024 00:01:44 +0000
Message-ID: <354029.c2461039842@nixpkgs.nixlore.dev>
In-Reply-To: <354029@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#issuecomment-2461039842
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO checklist for a first version:
- [x] Implement `--upgrade` and `--upgrade-all` flags for legacy Nix
- [x] Implement `--rollback`
- [x] `--specialisation`
- [x] Implement support for passing extra flags to the `nix` builder
- [x] `nixos-rebuild list-generations`

Out of scope for the first version:
- Remote host/builders (via SSH)
- `_NIXOS_REBUILD_EXEC`
- `nixos-rebuild repl` (calling old `nixos-rebuild` for now)
- `nix` build/bootstrap
- Probably many more things
