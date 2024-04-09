From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 16:12:40 +0000
Message-ID: <302136.rc1557932464@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557911793@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557911793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557932464
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +        details on supported values. All <option>_FILE values supported by
> +        upstream are supported here.
> +      '';
> +      example = literalExpression ''
> +        {
> +          APP_ENV = "production";
> +          APP_URL = "https://example.com";
> +          APP_KEY = "SomeKeyOfExactly32Chars";

We can, we can use `APP_KEY_FILE` instead. I'll change the example to that.
