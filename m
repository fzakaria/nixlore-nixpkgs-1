From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubdsrv: init at v1.1-rc1 and enable as dependency of libnbd
Date: Wed, 25 Oct 2023 02:13:59 +0000
Message-ID: <263235.rc1371032133@nixpkgs.nixlore.dev>
In-Reply-To: <263235.r1696195937@nixpkgs.nixlore.dev>
References: <263235@nixpkgs.nixlore.dev> <263235.r1696195937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263235#discussion_r1371032133
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7820,6 +7820,8 @@ with pkgs;
>  
>    trompeloeil = callPackage ../development/libraries/trompeloeil { };
>  
> +  ubdsrv = callPackage ../development/libraries/ubdsrv { };

```suggestion
```

Move the default.nix file to by-name/ub/ubdsrv/package.nix
