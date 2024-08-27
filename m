From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Tue, 27 Aug 2024 00:25:53 +0000
Message-ID: <337557.rc1731970482@nixpkgs.nixlore.dev>
In-Reply-To: <337557.patch.7855201741d7@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev> <337557.patch.7855201741d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#discussion_r1731970482
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fragment-mono/package.nix b/pkgs/by-name/fr/fragment-mono/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fragment-mono";
> +  version = "1.21";
> +
> +  src = fetchzip {
> +    url = "https://github.com/weiweihuanghuang/${pname}/releases/download/${version}/${pname}-${version}.zip";

```suggestion
    url = "https://github.com/weiweihuanghuang/fragment-mono/releases/download/${finalAttrs.version}/fragment-mono-${finalAttrs.version}.zip";
```
#277994
