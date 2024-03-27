From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Wed, 27 Mar 2024 18:06:35 +0000
Message-ID: <298048.rc1541616841@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1535693586@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1535693586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1541616841
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +{
> +  # Helpers
> +  fetchurl
> +, lib
> +, stdenvNoCC
> +, # Dependencies
> +  llvmPackages

done, works: 734d6765102adb6886f94d44be9ae24a1c504778
