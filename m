From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 10:13:34 +0000
Message-ID: <336028.c2298492825@nixpkgs.nixlore.dev>
In-Reply-To: <336028@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#issuecomment-2298492825
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixfmt pkgs/by-name/an/ankama-launcher/package.nix` doesn't give me any ouput when I run it in a nix-shell. I don't know why it fails.

```bash
nix-shell -p nixfmt-rfc-style
cd /path/to/nixpkgs/pkgs/by-name/an/ankama-launcher
nixfmt package.nix
```
