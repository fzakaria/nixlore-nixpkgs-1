From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Sat, 05 Jul 2025 09:03:28 +0000
Message-ID: <420685.c3038563170@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3038563170
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on an M1 Pro Macbook running [nixos-apple-silicon](https://github.com/nix-community/nixos-apple-silicon/). `quickshell` from Nixpkgs runs fine.

Do you have the exact path for the quickshell thing? `realpath $(which quickshell)` for the broken one.

Is it possible your Nix store is corrupt? Try `nix store verify --all`
