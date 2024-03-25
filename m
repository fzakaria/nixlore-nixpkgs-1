From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Mon, 25 Mar 2024 11:39:24 +0000
Message-ID: <298048.rc1537452099@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1535693586@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1535693586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1537452099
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

It builds without errors, so when should this be a problem?
