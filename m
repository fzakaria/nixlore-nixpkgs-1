From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sha2wordlist: init at unstable-2023-02-20
Date: Mon, 13 Nov 2023 03:53:45 +0000
Message-ID: <266727.rc1390601167@nixpkgs.nixlore.dev>
In-Reply-To: <266727.rc1390420165@nixpkgs.nixlore.dev>
References: <266727@nixpkgs.nixlore.dev> <266727.rc1390420165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266727#discussion_r1390601167
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13131,6 +13131,8 @@ with pkgs;
>  
>    sha1collisiondetection = callPackage ../tools/security/sha1collisiondetection { };
>  
> +  sha2wordlist = callPackage ../tools/security/sha2wordlist { };
> +

I did not see that merged already.
