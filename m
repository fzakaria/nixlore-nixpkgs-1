From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genealogos: init at 1.0.0
Date: Thu, 20 Mar 2025 19:53:26 +0000
Message-ID: <309849.rc2006351482@nixpkgs.nixlore.dev>
In-Reply-To: <309849.patch.766bdd1d2c8a@nixpkgs.nixlore.dev>
References: <309849@nixpkgs.nixlore.dev> <309849.patch.766bdd1d2c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309849#discussion_r2006351482
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1000,6 +1000,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa VideoToolbox;
>    };
>  
> +  inherit (callPackage ../development/tools/genealogos { }) genealogos-cli genealogos-api;

Why not `pkgs/by-name`?
