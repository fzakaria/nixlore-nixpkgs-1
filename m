From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sat, 30 Nov 2024 17:42:18 +0000
Message-ID: <350069.rc1864374988@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1864374988
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19120,4 +19120,6 @@ with pkgs;
>    biblioteca = callPackage ../by-name/bi/biblioteca/package.nix {
>      webkitgtk = webkitgtk_6_0;
>    };
> +
> +  wivrn = qt6Packages.callPackage ../applications/video/wivrn { };

Instead of using qt6Packages like this, you can keep wivrn a by-name package and just pull in `qt6` as an input.
