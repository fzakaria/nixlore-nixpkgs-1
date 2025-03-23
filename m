From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Sun, 23 Mar 2025 19:27:19 +0000
Message-ID: <392487.rc2009206404@nixpkgs.nixlore.dev>
In-Reply-To: <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2009206404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-x5kbNvQn1RxGaHGnXWKAkaBfwCpGW7lHlkHaYRGqCyE=";
> +  };
> +
> +  dependencies = [ junit-xml ];
> +
> +  pythonImportsCheck = [ "unity_test_parser" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/208242
