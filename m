From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Tue, 11 Jun 2024 21:03:21 +0000
Message-ID: <318548.rc1635478945@nixpkgs.nixlore.dev>
In-Reply-To: <318548.r2111446530@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.r2111446530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1635478945
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19669,6 +19669,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  tbump = python3Packages.callPackage ../development/tools/tbump {};
> +

This is not required if you move to `pkgs/by-name`.
