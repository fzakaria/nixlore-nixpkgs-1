From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Fri, 06 Dec 2024 06:38:03 +0000
Message-ID: <361364.rc1872674146@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1871726207@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1871726207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1872674146
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,63 +1,96 @@
> [...]
> -    hash = "sha256-IdpSRb66G+WzTv/BC29r2OjO1b4VdWbV6OSzOoiFAO0=";
> +    hash = "sha256-W1Ap6yTryBDozKe3aO413Fu0RBul9kEA9ACUTdYyOKM=";
>    };
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  postPatch =
> +    let
> +      udevadm = lib.getExe' systemd "udevadm";

Yes, fair. I inlined everything.
