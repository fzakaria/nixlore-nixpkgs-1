From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.2
Date: Sat, 21 Dec 2024 13:58:57 +0000
Message-ID: <358877.rc1894633795@nixpkgs.nixlore.dev>
In-Reply-To: <358877.patch.059d94c566e2@nixpkgs.nixlore.dev>
References: <358877@nixpkgs.nixlore.dev> <358877.patch.059d94c566e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358877#discussion_r1894633795
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -10,72 +10,61 @@
> [...]
> +      npm-hash
>        ;
> -    meta = meta-unwrapped;
> -
>    };
>  
> -  sysproxy-hash = "sha256-TEC51s/viqXUoEH9rJev8LdC2uHqefInNcarxeogePk=";
> +  npm-hash = "sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=";

Still getting a hash mismatch:

```
 error: hash mismatch in fixed-output derivation '/nix/store/1zvzmpw4l82dgwbxs4lfd8qhj8jr7x1x-clash-verge-rev-pnpm-deps.drv':
         specified: sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=
            got:    sha256-y+5bTzQwrVqSxBGBSQ3Pz3hTvzgPykYQjQ+dE3vj/Yw=
```
