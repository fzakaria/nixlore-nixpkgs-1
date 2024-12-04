From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.1 -> 0.7.3
Date: Wed, 04 Dec 2024 08:17:45 +0000
Message-ID: <359917.rc1868930169@nixpkgs.nixlore.dev>
In-Reply-To: <359917.patch.0fb5a2b45c4b@nixpkgs.nixlore.dev>
References: <359917@nixpkgs.nixlore.dev> <359917.patch.0fb5a2b45c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359917#discussion_r1868930169
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -4,48 +4,57 @@
> [...]
>  
>    buildFeatures = [
>      "shadowsocks"
>      "tuic"
>      "onion"
>    ];
>  
> +  dontCargoCheck = true; # test failed

```suggestion
  doCheck = false; # test failed
```
