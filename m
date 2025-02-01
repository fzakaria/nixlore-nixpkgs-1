From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: init at v48.2
Date: Sat, 01 Feb 2025 21:23:32 +0000
Message-ID: <378641.rc1938348126@nixpkgs.nixlore.dev>
In-Reply-To: <378641@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641#discussion_r1938348126
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -911,6 +911,7 @@ with pkgs;
>    adlplug = callPackage ../applications/audio/adlplug {
>      jack = libjack2;
>    };
> +

Be sure to remove this added line.
