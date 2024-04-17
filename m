From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy: add oidc-issuer-url flag
Date: Wed, 17 Apr 2024 20:19:04 +0000
Message-ID: <303224.rc1569480612@nixpkgs.nixlore.dev>
In-Reply-To: <303224.patch.87bbc5fbbed9@nixpkgs.nixlore.dev>
References: <303224@nixpkgs.nixlore.dev> <303224.patch.87bbc5fbbed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303224#discussion_r1569480612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -131,6 +132,15 @@ in
>        example = "123456.apps.googleusercontent.com";
>      };
>  
> +    oidcIssuerUrl = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = lib.mdDoc ''

```suggestion
      description = ''
```
