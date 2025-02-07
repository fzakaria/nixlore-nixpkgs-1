From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Tail-tray
Date: Fri, 07 Feb 2025 13:08:09 +0000
Message-ID: <380047.rc1946500650@nixpkgs.nixlore.dev>
In-Reply-To: <380047.rc1946480260@nixpkgs.nixlore.dev>
References: <380047@nixpkgs.nixlore.dev> <380047.rc1946480260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380047#discussion_r1946500650
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-jNnYJE7AbtTaXQoB165cKIqtx+t78GJOCt/HqVe9x+M=";
> +  };
> +
> +  nativeBuildInputs = with kdePackages; [
> +    cmake
> +    pkg-config
> +    qtbase

Done
