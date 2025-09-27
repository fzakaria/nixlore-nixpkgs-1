From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: sometimes "OSError: [Errno 5] Input/output error" on `nixos-rebuild switch/boot` / `swtich-to-configuration`
Date: Sat, 27 Sep 2025 14:58:23 +0000
Message-ID: <418157.c3341840737@nixpkgs.nixlore.dev>
In-Reply-To: <418157@nixpkgs.nixlore.dev>
References: <418157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418157#issuecomment-3341840737
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I always get it... The disk works totally fine in general 😕 

Edit: no idea what was going on there. After I've deleted all of `/boot/EFI/nixos` and `/boot/loader/entires/nixos-generation-*` it worked again 😅
