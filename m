From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Thu, 19 Sep 2024 14:33:42 +0000
Message-ID: <340707.rc1766953249@nixpkgs.nixlore.dev>
In-Reply-To: <340707.patch.eccfe1c0ad40@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev> <340707.patch.eccfe1c0ad40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#discussion_r1766953249
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
> @@ -1,59 +1,98 @@
> [...]
> -    sha256 = "sha256-0mfAx9b7MMnqfgKe8n2tsm/9e5LLS0cD+aO6Do85Ohs=";
> +  version = "6.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GenericMappingTools";
> +    repo = "gmt";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    sha256 = "sha256-KKIYhljCtk9t9CuvTLsSGvUkUwazWTm9ymBB3wLwSoI=";

```suggestion
    hash = "sha256-KKIYhljCtk9t9CuvTLsSGvUkUwazWTm9ymBB3wLwSoI=";
```
