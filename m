From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: switch to `switch-to-configuration-ng` by default
Date: Thu, 05 Sep 2024 08:09:37 +0000
Message-ID: <339727.rc1745008872@nixpkgs.nixlore.dev>
In-Reply-To: <339727.rc1745002178@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev> <339727.rc1745002178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727#discussion_r1745008872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -29,23 +25,17 @@ in
>  
>      enableNg = lib.mkOption {

Yes, I agree that would have been ideal. But since this option shouldn’t be around forever anyway, I just did what I had to to maintain compatibility.
