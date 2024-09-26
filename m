From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.biothings-client: init at 0.3.1
Date: Thu, 26 Sep 2024 18:52:04 +0000
Message-ID: <344340.rc1777591604@nixpkgs.nixlore.dev>
In-Reply-To: <344340.patch.0667d782323f@nixpkgs.nixlore.dev>
References: <344340@nixpkgs.nixlore.dev> <344340.patch.0667d782323f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344340#discussion_r1777591604
X-GitHub-Login: dotlambda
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

Does it really have a CLI?
