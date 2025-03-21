From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Fri, 21 Mar 2025 01:46:46 +0000
Message-ID: <374771.rc2006714490@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r2006714490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
> @@ -6,17 +6,15 @@
> [...]
>    pname = "hwdata";
> -  version = "0.392";
> +  version = "0.393";
>  
>    src = fetchFromGitHub {
>      owner = "vcrhonek";
>      repo = "hwdata";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
