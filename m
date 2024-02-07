From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Wed, 07 Feb 2024 13:27:15 +0000
Message-ID: <286993.rc1481474429@nixpkgs.nixlore.dev>
In-Reply-To: <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev> <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#discussion_r1481474429
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/lists.nix b/pkgs/applications/version-management/sourcehut/lists.nix
> @@ -14,26 +14,30 @@
> [...]
> +  gqlgen = import ./fix-gqlgen-trimpath.nix { inherit unzip; gqlgenVersion = "0.17.36"; };
>  
>    src = fetchFromSourcehut {
>      owner = "~sircmpwn";
>      repo = "lists.sr.ht";
>      rev = version;
> -    sha256 = "sha256-nQZRSTAyTWxcPHrRVCZ5TgcrNgrlxBFc1vRds0cQwA0=";
> +    sha256 = "sha256-rzOxlat7Lbgt0Wl6vvnAC+fS3MynFVKFvVdIdxgA5e0=";

```suggestion
    hash = "sha256-rzOxlat7Lbgt0Wl6vvnAC+fS3MynFVKFvVdIdxgA5e0=";
```
