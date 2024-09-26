From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.biothings-client: init at 0.3.1
Date: Thu, 26 Sep 2024 23:13:51 +0000
Message-ID: <344340.rc1777833574@nixpkgs.nixlore.dev>
In-Reply-To: <344340.rc1777591604@nixpkgs.nixlore.dev>
References: <344340@nixpkgs.nixlore.dev> <344340.rc1777591604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344340#discussion_r1777833574
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    meta = {
> +      changelog = "https://raw.githubusercontent.com/biothings/biothings_client.py/refs/heads/master/CHANGES.txt";
> +      description = "biothings_client is an easy-to-use Python wrapper to access any Biothings.api -based backend service.";
> +      homepage = "https://github.com/biothings/biothings_client.py";
> +      license = lib.licenses.bsd3;
> +      maintainers = with lib.maintainers; [ rayhem ];
> +      mainProgram = "biothings_client";

It does not 😄 I fumbled through this by looking at another package; I think I've fixed this per the top-level `README.md`
