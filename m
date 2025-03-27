From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Thu, 27 Mar 2025 00:42:22 +0000
Message-ID: <392487.rc2015183885@nixpkgs.nixlore.dev>
In-Reply-To: <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2015183885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ETCLabs/unity-test-parser/pull/4.patch";
> +      hash = "sha256-Kf19WyGC8BHc3izk3JnpWOXyTYRVuSsPHBGSunZoIfw=";
> +    })
> +
> +    (fetchpatch {
> +      url = "https://github.com/ETCLabs/unity-test-parser/pull/5.patch";

Same here.
