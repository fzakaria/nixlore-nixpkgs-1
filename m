From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlinhibit: init
Date: Wed, 29 May 2024 22:07:46 +0000
Message-ID: <315728.rc1619526153@nixpkgs.nixlore.dev>
In-Reply-To: <315728@nixpkgs.nixlore.dev>
References: <315728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315728#discussion_r1619526153
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41049,4 +41049,5 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +

Isn't necessary.
