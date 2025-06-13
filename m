From: "stackptr" <stackptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/authelia: add options for SMTP secrets
Date: Fri, 13 Jun 2025 21:43:13 +0000
Message-ID: <416242.rc2146144941@nixpkgs.nixlore.dev>
In-Reply-To: <416242.rc2145565081@nixpkgs.nixlore.dev>
References: <416242@nixpkgs.nixlore.dev> <416242.rc2145565081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416242#discussion_r2146144941
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -74,6 +74,30 @@ let
>                  '';
>                };
>  
> +              notifierSmtpPasswordFile = mkOption {
> +                type = types.nullOr types.path;

Good to know! The existing options use `types.path` as well -- do you think it's appropriate for this PR to address those options, too?
