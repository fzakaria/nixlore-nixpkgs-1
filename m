From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cq: init at 2024.06.24-12.10
Date: Sun, 23 Jun 2024 17:19:33 +0000
Message-ID: <321821.rc1650134974@nixpkgs.nixlore.dev>
In-Reply-To: <321821.rc1650060918@nixpkgs.nixlore.dev>
References: <321821@nixpkgs.nixlore.dev> <321821.rc1650060918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321821#discussion_r1650134974
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-Ir4IrUucouKz3gPPrpCigyb+utE8t0I1Hzb/Rb88haM=";
> +  };
> +
> +  graalvmDrv = graalvmCEPackages.graalvm-ce;
> +
> +  executable = "cq";
> +
> +  extraNativeImageBuildArgs = [

Done. As much as I want to stop using the prebuilt jar, I can't figure how to build the clojure part by hand.
