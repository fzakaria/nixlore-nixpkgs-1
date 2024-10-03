From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 14:02:15 +0000
Message-ID: <346043.rc1786283895@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786283895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  pname = "xcbuild";
> +
> +  outputs = [ "out" "xcrun" ];
> +
> +  # Once a version is released that includes
> +  # https://github.com/facebook/xcbuild/commit/183c087a6484ceaae860c6f7300caf50aea0d710,
> +  # we can stop doing this -pre thing.
> +  version = "0.1.2-pre";

I think I would prefer the update commit to come before the other ones. Though if this commit actually diffed properly I might feel differently.
