From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 09 Nov 2025 15:34:52 +0000
Message-ID: <348202.rc2508124605@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2507986836@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2507986836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2508124605
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  curl,
> +  apple-sdk,
> +  openssl,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "azure-sdk-for-cpp";
> +
> +  propagatedBuildInputs = [

This is basically just a convenience wrapper that "re-exports" all packages contained in the set.
