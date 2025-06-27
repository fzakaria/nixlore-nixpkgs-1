From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:00:28 +0000
Message-ID: <416148.rc2172112503@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172112503
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +
> +      letsEncryptEmail = lib.mkOption {
> +        type = with lib.types; nullOr str;
> +        default = config.security.acme.defaults.email;
> +        defaultText = lib.literalExpression "config.security.acme.defaults.email";
> +        description = ''
> +          An email address for SSL certificate registration with Lets Encrypt. This should be an email you have access to.
> +        '';

```suggestion
        description = ''
          An email address for SSL certificate registration with Let's Encrypt. This should be an email you have access to.
        '';
```
