From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mbzero: init at 0.4
Date: Fri, 21 Feb 2025 18:41:48 +0000
Message-ID: <365120.rc1966007333@nixpkgs.nixlore.dev>
In-Reply-To: <365120.rc1903189321@nixpkgs.nixlore.dev>
References: <365120@nixpkgs.nixlore.dev> <365120.rc1903189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365120#discussion_r1966007333
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbzero/default.nix b/pkgs/development/python-modules/mbzero/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dependencies = [
> +    requests
> +    requests-oauthlib
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

sorry i missed this

while i couldn't find `pythonCheckImports` in the manual i added `pythonImportsCheckHook` which is probably what you meant
