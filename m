From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Wed, 29 May 2024 11:57:03 +0000
Message-ID: <315400.rc1618755422@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r1618755422
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "attrs_strict" ];
> +
> +  meta = {
> +    description = "Python package which contains runtime validation for attrs data classes based on the types existing in the typing module";
> +    homepage = "https://github.com/bloomberg/attrs-strict";
> +    changelog = "https://github.com/bloomberg/attrs-strict/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

If you want to have them, you'll have to maintain them.
