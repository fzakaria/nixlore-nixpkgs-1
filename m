From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.23.1 -> 1.23.2
Date: Thu, 06 Feb 2025 14:07:33 +0000
Message-ID: <379712.rc1944790089@nixpkgs.nixlore.dev>
In-Reply-To: <379712.patch.3c6ec0ab8004@nixpkgs.nixlore.dev>
References: <379712@nixpkgs.nixlore.dev> <379712.patch.3c6ec0ab8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379712#discussion_r1944790089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -35,18 +35,18 @@ let
> [...]
>    pname = "gitea";
> -  version = "1.23.1";
> +  version = "1.23.2";
>  
>    src = fetchFromGitHub {
>      owner = "go-gitea";
>      repo = "gitea";
>      rev = "v${gitea.version}";

```suggestion
    tag = "v${gitea.version}";
```
