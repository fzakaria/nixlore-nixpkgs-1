From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] interactive-html-bom: init at 9.2.0
Date: Fri, 07 Mar 2025 20:26:20 +0000
Message-ID: <387628.rc1985658786@nixpkgs.nixlore.dev>
In-Reply-To: <387628.patch.8bf6e7903def@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev> <387628.patch.8bf6e7903def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628#discussion_r1985658786
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  fetchFromGitHub,
> +  kicad-small,
> +  lib,
> +  python3Packages,
> +}:

```suggestion
{
  lib,
  python3Packages,
  fetchFromGitHub,
  kicad-small,
}:
```
