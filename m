From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android-file-transfer: 4.4 -> 4.5
Date: Fri, 23 May 2025 08:10:14 +0000
Message-ID: <407241.rc2104059711@nixpkgs.nixlore.dev>
In-Reply-To: <407241.patch.231eb1df8fd3@nixpkgs.nixlore.dev>
References: <407241@nixpkgs.nixlore.dev> <407241.patch.231eb1df8fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407241#discussion_r2104059711
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16170,7 +16170,7 @@ with pkgs;
>  
>    ### MISC
>  
> -  android-file-transfer = libsForQt5.callPackage ../tools/filesystems/android-file-transfer { };
> +  android-file-transfer = callPackage ../tools/filesystems/android-file-transfer { };

You can move to by-name directly
