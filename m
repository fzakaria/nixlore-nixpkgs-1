From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 08 Jul 2025 04:11:02 +0000
Message-ID: <398587.rc2191432993@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2191432993
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/service.nix b/nixos/modules/services/networking/firewalld/service.nix
> @@ -0,0 +1,121 @@
> [...]
> +      firewalld service configuration files. See {manpage}`firewalld.service(5)`.
> +    '';
> +    default = { };
> +    type = attrsOf (submodule {
> +      options = {
> +        version = mkOption {
> +          type = nullOr nonEmptyStr;
> +          description = "";

also
