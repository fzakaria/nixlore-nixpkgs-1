From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Mon, 19 Feb 2024 11:28:42 +0000
Message-ID: <287864.rc1494409335@nixpkgs.nixlore.dev>
In-Reply-To: <287864.rc1494389620@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.rc1494389620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1494409335
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  prePatch = ''
> +    substituteInPlace tests.py --replace "py.test" "pytest"
> +  '';
> +
> +  meta = {
> +    description = "Transpiles a superset of python to allow easy inline imports";
> +    homepage = "https://github.com/ioistired/import-expression-parser";
> +    license = with lib.licenses; [ mit psfl ];

In the repository:
https://github.com/NixOS/nixpkgs/blob/86ef6bd96b6279e1a4a53236d341f5df1ede3803/lib/licenses.nix#L1001
