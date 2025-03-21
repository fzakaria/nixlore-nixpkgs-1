From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Fri, 21 Mar 2025 01:46:54 +0000
Message-ID: <374771.rc2006714569@nixpkgs.nixlore.dev>
In-Reply-To: <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev> <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r2006714569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -3,43 +3,63 @@
> [...]
>    pname = "lact";
> -  version = "0.6.0";
> +  version = "0.7.2";
>  
>    src = fetchFromGitHub {
>      owner = "ilya-zlobintsev";
>      repo = "LACT";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
