From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.19.2 -> 4.22.2
Date: Tue, 18 Feb 2025 16:52:08 +0000
Message-ID: <382863.rc1960136016@nixpkgs.nixlore.dev>
In-Reply-To: <382863.patch.844aa452a827@nixpkgs.nixlore.dev>
References: <382863@nixpkgs.nixlore.dev> <382863.patch.844aa452a827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382863#discussion_r1960136016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "lego";
> -  version = "4.19.2";
> +  version = "4.22.2";
>  
>    src = fetchFromGitHub {
>      owner = "go-acme";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    repo = "lego";
    tag = "v${version}";
```
