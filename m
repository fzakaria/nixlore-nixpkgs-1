From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monado: 24.0.0 -> 25.0.0
Date: Sat, 19 Apr 2025 10:15:12 +0000
Message-ID: <399868.rc2051446550@nixpkgs.nixlore.dev>
In-Reply-To: <399868.patch.65c2366c4dbf@nixpkgs.nixlore.dev>
References: <399868@nixpkgs.nixlore.dev> <399868.patch.65c2366c4dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399868#discussion_r2051446550
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -66,14 +65,14 @@
> [...]
> -  version = "24.0.0";
> +  version = "25.0.0";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.freedesktop.org";
>      owner = "monado";
>      repo = "monado";
>      rev = "refs/tags/v${finalAttrs.version}";

nipick
```suggestion
    tag = "v${finalAttrs.version}";
```
