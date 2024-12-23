From: "TheGiraffe3" <TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mesa -> libgbm, hopefully the last time
Date: Mon, 23 Dec 2024 16:02:42 +0000
Message-ID: <367674.rc1895906896@nixpkgs.nixlore.dev>
In-Reply-To: <367674.patch.f36e2fdd548b@nixpkgs.nixlore.dev>
References: <367674@nixpkgs.nixlore.dev> <367674.patch.f36e2fdd548b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367674#discussion_r1895906896
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesa-demos/package.nix b/pkgs/by-name/me/mesa-demos/package.nix
> @@ -7,6 +7,7 @@
>    libGLU,
>    libX11,
>    libXext,
> +  libgbm,
>    mesa,

Does this line need to be removed then?
