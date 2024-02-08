From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libafs.ko module fails to load on AARCH64 with 'unsupported RELA relocation: 311'
Date: Thu, 08 Feb 2024 09:34:26 +0000
Message-ID: <284501.c1933684073@nixpkgs.nixlore.dev>
In-Reply-To: <284501@nixpkgs.nixlore.dev>
References: <284501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284501#issuecomment-1933684073
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PIC is already disabled in `pkgs/servers/openafs/1.8/module.nix`. I can only guess that there are some hard-coded flags in the make files.
