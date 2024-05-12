From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 10:34:58 +0000
Message-ID: <310701.rc1597608289@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1597561931@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1597561931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597608289
X-GitHub-Login: bwkam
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

I wasn't sure of the best place to put it, so I looked for where youtube-dl is and had it there. Where does it have to be instead?
