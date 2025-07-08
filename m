From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Tue, 08 Jul 2025 18:36:21 +0000
Message-ID: <414502.rc2193204362@nixpkgs.nixlore.dev>
In-Reply-To: <414502.patch.704a7b9372e8@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev> <414502.patch.704a7b9372e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#discussion_r2193204362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -490,19 +492,6 @@ in
>          type = lib.types.str;
>        };
>  
> -      otpSecretFile = lib.mkOption {

The removal of this option and the addition of the mkRemovedOptionModule should be in the same commit. I would suggest to just squash them together as the module changes are required to use the updated package. 😅
