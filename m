From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: 0.17.0-unstable-2024-08-12 -> 0.18.0
Date: Fri, 16 Aug 2024 13:25:40 +0000
Message-ID: <335113.rc1719839704@nixpkgs.nixlore.dev>
In-Reply-To: <335113.patch.d44272ca74f5@nixpkgs.nixlore.dev>
References: <335113@nixpkgs.nixlore.dev> <335113.patch.d44272ca74f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335113#discussion_r1719839704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/delta/default.nix b/pkgs/applications/version-management/delta/default.nix
> @@ -11,16 +11,16 @@
> [...]
> +  version = "0.18.0";
>  
>    src = fetchFromGitHub {
>      owner = "dandavison";
>      repo = pname;
> -    rev = "a01141b72001f4c630d77cf5274267d7638851e4";
> -    hash = "sha256-My51pQw5a2Y2VTu39MmnjGfmCavg8pFqOmOntUildS0=";
> +    rev = "${version}";

```suggestion
    rev = "refs/tags/${version}";
```
