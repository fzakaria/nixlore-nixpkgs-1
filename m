From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 22:13:07 +0000
Message-ID: <424954.rc2205915935@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205017196@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205017196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205915935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -200,6 +200,14 @@ in
>          '';
>        };
>  
> +      configurePostfix = lib.mkOption {

The resulting configuration is already guarded around `config.services.postfix.enable`. This is like it is in tlsrpt and postfix-tlspol.
