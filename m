From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Tue, 13 Aug 2024 12:28:51 +0000
Message-ID: <334134.rc1715210081@nixpkgs.nixlore.dev>
In-Reply-To: <334134.rc1713955067@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.rc1713955067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1715210081
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9141,6 +9141,8 @@ self: super: with self; {
>  
>    nltk = callPackage ../development/python-modules/nltk { };
>  
> +  textblob = callPackage ../development/python-modules/textblob { };

Some packages are not in order. I have added `textblob` in right place.
