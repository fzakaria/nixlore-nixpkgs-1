From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Tue, 03 Dec 2024 18:32:17 +0000
Message-ID: <361364.rc1868215612@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1868212279@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1868212279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1868215612
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,35 +1,37 @@
> [...]
>      repo = "hhd";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-IdpSRb66G+WzTv/BC29r2OjO1b4VdWbV6OSzOoiFAO0=";
> +    hash = "sha256-W1Ap6yTryBDozKe3aO413Fu0RBul9kEA9ACUTdYyOKM=";
>    };
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  dependencies = with python3Packages; [

Sure, done.
