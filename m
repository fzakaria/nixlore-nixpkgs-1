From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Tue, 08 Jul 2025 20:18:14 +0000
Message-ID: <414502.rc2193369130@nixpkgs.nixlore.dev>
In-Reply-To: <414502.rc2193204362@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev> <414502.rc2193204362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#discussion_r2193369130
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -490,19 +492,6 @@ in
>          type = lib.types.str;
>        };
>  
> -      otpSecretFile = lib.mkOption {

Oh yes that was my plan to squash everything before merging.
