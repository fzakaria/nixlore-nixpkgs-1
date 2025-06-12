From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vobcopy: 1.2.0 -> 1.2.1; change upstream
Date: Thu, 12 Jun 2025 14:30:16 +0000
Message-ID: <416156.rc2142929031@nixpkgs.nixlore.dev>
In-Reply-To: <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
References: <416156@nixpkgs.nixlore.dev> <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416156#discussion_r2142929031
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vobcopy/package.nix b/pkgs/by-name/vo/vobcopy/package.nix
> @@ -1,32 +1,34 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.vobcopy.org/download/vobcopy-${version}.tar.bz2";
> -    sha256 = "01l1yihbd73srzghzzx5dgfg3yfb5kml5dix52mq0snhjp8h89c9";
> +  src = fetchFromGitHub {
> +    owner = "barak";
> +    repo = "vobcopy";
> +    rev = version;

```suggestion
    tag = version;
```
