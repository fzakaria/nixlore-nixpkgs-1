From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Sat, 17 May 2025 20:44:17 +0000
Message-ID: <407736.rc2094205948@nixpkgs.nixlore.dev>
In-Reply-To: <407736.rc2094200796@nixpkgs.nixlore.dev>
References: <407736@nixpkgs.nixlore.dev> <407736.rc2094200796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736#discussion_r2094205948
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -634,6 +634,15 @@ let
> [...]
> +        forwardPass = lib.mkOption {
> +          type = lib.types.bool;
> +          default = false;
> +          description = ''
> +            The entered password is put on the stack for other
> +            PAM modules to use.
> +          '';
> +        };

Fixed.
