From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 22:11:29 +0000
Message-ID: <310701.rc1597724367@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1597720989@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1597720989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597724367
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7738,6 +7738,10 @@ with pkgs;
>  
>    zoxide = callPackage ../tools/misc/zoxide { };
>  
> +  zotify = callPackage ../by-name/zo/zotify/package.nix {
> +    inherit fetchFromGitHub python3Packages protobuf_21 lib;
> +  };
> +

Ah, so do I add the attributes back?
Edit: sorry I misread, yeah since there are no extra attrs, removing it builds fine.
