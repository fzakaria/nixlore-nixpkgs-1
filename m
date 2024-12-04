From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lltex-ls-plus: init at 17.0.1; vscode-extensions.ltex-plus.vscode-ltex-plus: init at 14.0.2
Date: Wed, 04 Dec 2024 18:13:22 +0000
Message-ID: <342724.rc1870052889@nixpkgs.nixlore.dev>
In-Reply-To: <342724.patch.2038eda32702@nixpkgs.nixlore.dev>
References: <342724@nixpkgs.nixlore.dev> <342724.patch.2038eda32702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342724#discussion_r1870052889
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ltex-ls-plus";
> +  version = "17.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ltex-plus/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/ltex-plus/ltex-ls-plus/releases/download/${version}/ltex-ls-plus-${version}.tar.gz";
```
#277994
