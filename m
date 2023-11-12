From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sha2wordlist: init at unstable-2023-02-20
Date: Sun, 12 Nov 2023 14:13:12 +0000
Message-ID: <266727.rc1390420165@nixpkgs.nixlore.dev>
In-Reply-To: <266727.r1726268442@nixpkgs.nixlore.dev>
References: <266727@nixpkgs.nixlore.dev> <266727.r1726268442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266727#discussion_r1390420165
X-GitHub-Login: Lurkki14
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

```suggestion
```
New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
