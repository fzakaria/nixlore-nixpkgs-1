From: "pjlover95" <pjlover95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion blocking upgrade on boot.swraid.mdadmConf setting to config value.
Date: Wed, 01 Nov 2023 21:22:31 +0000
Message-ID: <264669.c1789707425@nixpkgs.nixlore.dev>
In-Reply-To: <264669@nixpkgs.nixlore.dev>
References: <264669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264669#issuecomment-1789707425
X-GitHub-Login: pjlover95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the direction, @eclairevoyant .  The odd thing: this exact config was working just fine until a recent ```nix-channel --update```.  I went ahead and removed the 2 environment references, and just directly set the boot.swraid.mdadmConf variable instead, and now it's working.  So thanks for the pointer. :)
