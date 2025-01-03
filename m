From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.oelint-parser: 5.1.0 -> 6.5.0, oelint-adv: 6.1.0 -> 6.6.6
Date: Fri, 03 Jan 2025 10:40:01 +0000
Message-ID: <369754.rc1901662536@nixpkgs.nixlore.dev>
In-Reply-To: <369754.patch.8c6f4ad9d6a4@nixpkgs.nixlore.dev>
References: <369754@nixpkgs.nixlore.dev> <369754.patch.8c6f4ad9d6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369754#discussion_r1901662536
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
> @@ -7,14 +7,14 @@
> [...]
> -  version = "6.1.0";
> +  version = "6.6.6";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "priv-kweihmann";
>      repo = "oelint-adv";
>      rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
