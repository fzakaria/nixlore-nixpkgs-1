From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 02:22:17 +0000
Message-ID: <350069.rc1864706443@nixpkgs.nixlore.dev>
In-Reply-To: <350069.rc1864374988@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.rc1864374988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1864706443
X-GitHub-Login: PassiveLemon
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

Good to know, I will try to move it back
