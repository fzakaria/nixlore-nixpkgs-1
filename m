From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_bettercap:_2.32.0_=E2=86=92_2.41.0?=
Date: Fri, 28 Feb 2025 23:47:02 +0000
Message-ID: <385937.rc1976124627@nixpkgs.nixlore.dev>
In-Reply-To: <385937.patch.e4e421126c2c@nixpkgs.nixlore.dev>
References: <385937@nixpkgs.nixlore.dev> <385937.patch.e4e421126c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385937#discussion_r1976124627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
> @@ -12,16 +12,16 @@
> [...]
>  buildGo122Module rec {
>    pname = "bettercap";
> -  version = "2.32.0";
> +  version = "2.41.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "bettercap";
    repo = "bettercap";
```
