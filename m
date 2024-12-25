From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
Date: Wed, 25 Dec 2024 20:40:41 +0000
Message-ID: <366219.rc1897471694@nixpkgs.nixlore.dev>
In-Reply-To: <366219.patch.62daff4d21e7@nixpkgs.nixlore.dev>
References: <366219@nixpkgs.nixlore.dev> <366219.patch.62daff4d21e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366219#discussion_r1897471694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    pname = "distribution";
> -  version = "3.0.0-rc.1";
> +  version = "3.0.0-rc.2";
>  
>    src = fetchFromGitHub {
>      owner = "distribution";
>      repo = "distribution";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
If you don't mind, please use the new `tag` argument which is preferred.
