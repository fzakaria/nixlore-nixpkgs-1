From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 18:40:26 +0000
Message-ID: <310701.rc1597690014@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1597561931@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1597561931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597690014
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17407,6 +17410,8 @@ self: super: with self; {
>      inherit (pkgs) zopfli;
>    };
>  
> +  zotify = callPackage ../tools/misc/zotify { };
> +

It should usually be in pkgs/top-level/all-packages.nix. I think python libraries are meant to go here.
