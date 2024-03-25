From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Mon, 25 Mar 2024 08:57:06 +0000
Message-ID: <298048.c2017502176@nixpkgs.nixlore.dev>
In-Reply-To: <298048@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#issuecomment-2017502176
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So with this packaged in nixpkgs, how would anyone use it? Is there still the plan of having this as a bootloader for NixOS or can this be used without the module?

Yes, it is useful. One can create (hybrid)bootable images using Limine as bootloader with the tools build in the derivation. Similar to what `grub-mkrescue` or `grub-mkstandalone` can do

I prototyped a usage of it here: <https://github.com/phip1611/nixos-configs/pull/54> (see `createHybridMultibootIso`)
