From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Thu, 15 Feb 2024 16:22:04 +0000
Message-ID: <283860.rc1491277269@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1478374790@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1478374790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1491277269
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = let
> +    finalJvmFlags = [
> +      "-client"
> +      "--add-modules"
> +      "javafx.swing,javafx.controls,javafx.graphics"
> +      "-classpath"
> +      "${placeholder "out"}/libexec/*"
> +    ] ++ jvmFlags ++ [ "Moneydance" ];

Friendly ping for @SuperSandro2000
