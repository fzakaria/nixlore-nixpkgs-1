From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 17:35:04 +0000
Message-ID: <405980.rc2091676556@nixpkgs.nixlore.dev>
In-Reply-To: <405980.rc2091623885@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev> <405980.rc2091623885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#discussion_r2091676556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -37,17 +35,22 @@ buildPythonPackage rec {
> [...]
> +      "test_idle_loop"
> +    ];
>  
>    pythonImportsCheck = [ "aioimaplib" ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Python asyncio IMAP4rev1 client library";

Not really a fork, the old repo redirects to the new one.
