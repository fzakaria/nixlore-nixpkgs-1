From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 12:27:34 +0000
Message-ID: <262686.c1774081370@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774081370
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![20231022_20h24m16s_grim](https://github.com/NixOS/nixpkgs/assets/30264485/74245458-6815-4ca9-9bce-dbad2296dbd0)

Adding a `--pipe` flag could prevent it from hanging.

I guess we should add a `--pipe` flag in `nixos-rebuild.sh`?
