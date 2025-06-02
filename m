From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.modularcalculator: init at 1.5.0
Date: Mon, 02 Jun 2025 11:48:56 +0000
Message-ID: <412879.rc2120911290@nixpkgs.nixlore.dev>
In-Reply-To: <412879.rc2119244915@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev> <412879.rc2119244915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879#discussion_r2120911290
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    scipy
> +  ];
> +
> +  dependencies = [ strct ];
> +
> +  meta = {
> +    description = "Powerful modular calculator engine";
> +    homepage = "https://github.com/JordanL2/ModularCalculatorInterface";

Applied in commit 1de328facdb2ff65971fe86da1d2f1baac54a7aa
