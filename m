From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 21 Aug 2024 03:35:56 +0000
Message-ID: <324911.c2300580205@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2300580205
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using GRUB? I suspect to properly support legacy boot GRUB support would be needed.

> When I originally tried to get Xen running on NixOS (with the original code which only supported 4.15) I never did get this working.

@digitalrayne  I'm testing this with GRUB, and the default configuration `nixos-generate-config` gives me.

Also, I remembered Xen is working last time I tried evaluating it on NixOS. It's probably at round 23.11, which at that time the old Xen version is already marked at insecure. I purposely enabled CSM for that specific test and Dom0 was successfully booted after a long session of building, as shown by `xl list`.
