From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sat, 01 Feb 2025 19:43:41 +0000
Message-ID: <377064.rc1938333826@nixpkgs.nixlore.dev>
In-Reply-To: <377064.patch.af541d476aca@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.patch.af541d476aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938333826
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "penpot-desktop";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "author-more";
> +    repo = "penpot-desktop";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
