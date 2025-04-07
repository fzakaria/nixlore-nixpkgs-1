From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 23:39:48 +0000
Message-ID: <393509.rc2032150521@nixpkgs.nixlore.dev>
In-Reply-To: <393509.rc2032150318@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.rc2032150318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2032150521
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
> @@ -8,6 +8,7 @@
>    curl,
>    nix,
>    nlohmann_json,
> +  libarchive,

I would think we can strip out propagated deps just as we do in the nix-eval-jobs upstream build.
