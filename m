From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Fri, 24 Nov 2023 11:44:46 +0000
Message-ID: <268588.rc1404265379@nixpkgs.nixlore.dev>
In-Reply-To: <268588.r1747811659@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.r1747811659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1404265379
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -240,6 +240,8 @@ with pkgs;
>  
>    alire = callPackage ../development/tools/build-managers/alire { };
>  
> +  alp = callPackage ../by-name/al/alp/package.nix { };
> +

```suggestion
```

The by-name hierarchy uses an automatic registration.
