From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mealie: add extraOptions to allow setting trusted proxies
Date: Tue, 27 May 2025 18:15:52 +0000
Message-ID: <408843.rc2109856672@nixpkgs.nixlore.dev>
In-Reply-To: <408843.rc2108317912@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev> <408843.rc2108317912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843#discussion_r2109856672
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -60,6 +69,12 @@ in
>          '';
>        };
>      };
> +
> +    trustedProxies = lib.mkOption {

I'd like a wiki page, but I probably won't have enough time to write it right now. We can drop the option if you think it's too specific.
