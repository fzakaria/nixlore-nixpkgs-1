From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Mon, 02 Jun 2025 17:03:21 +0000
Message-ID: <413039.c2931618380@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-2931618380
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we utilise https://github.com/NixOS/nixpkgs/blob/6a51e9eec9a08bd5e5430cffcfc027a910067bc4/nixos/modules/system/boot/uki.nix?

I can't really tell where the UKI ends up. If the script can find it easily, yes. Bootspec extension is preferred.

> If we want to wait for Bootspec v2, it will be long one as nobody steers the RFC actively yet. 

When using an extension there isn't any need to wait for bootspec v2. I think.
