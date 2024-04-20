From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: allow int and float in environment variables
Date: Sat, 20 Apr 2024 17:41:30 +0000
Message-ID: <276818.c2067739255@nixpkgs.nixlore.dev>
In-Reply-To: <276818@nixpkgs.nixlore.dev>
References: <276818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276818#issuecomment-2067739255
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a little note, this might be a breaking change, because:
```nix
nix-repl> "${/etc/nixos}"
"/nix/store/92iarj2qa7kfalx247sqa333i995zycr-nixos"

nix-repl> toString /etc/nixos
"/etc/nixos"
```

See https://github.com/NixOS/nix/issues/7327
