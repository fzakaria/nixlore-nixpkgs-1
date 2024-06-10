From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 10 Jun 2024 11:09:02 +0000
Message-ID: <307459.rc1633066160@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.bb33682f3a55@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.bb33682f3a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1633066160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -14,6 +23,31 @@ in
> [...]
> +      type = types.listOf types.package;
> +      default = [ ];
> +      defaultText = literalExpression "[]";
> +      example = literalExpression ''
> +        with freshrss-extensions; [
> +          youtube
> +        ] ++ [
> +          (freshrss-utils.buildFreshRssExtension rec {

```suggestion
          (freshrss-utils.buildFreshRssExtension {
```
