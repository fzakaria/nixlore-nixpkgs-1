From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 07 Aug 2024 04:50:41 +0000
Message-ID: <331006.rc1706376771@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1706376771
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tmr232";
> +    repo = "mdformat-wikilink";
> +    rev = "v${version}";
> +    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
See documentation for attributes.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
