From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-hoot: init at 0.5.0
Date: Tue, 31 Dec 2024 12:07:43 +0000
Message-ID: <366103.rc1900081866@nixpkgs.nixlore.dev>
In-Reply-To: <366103.patch.0fec56e5229d@nixpkgs.nixlore.dev>
References: <366103@nixpkgs.nixlore.dev> <366103.patch.0fec56e5229d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366103#discussion_r1900081866
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  configureFlags = [
> +    "--with-guile-site-dir=$(out)/${guile.siteDir}"
> +    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
> +  ];
> +
> +  meta = {
> +    description = "A Scheme to WebAssembly compiler backend for GNU Guile and a general purpose WASM toolchain.";

```suggestion
    description = "Scheme to WebAssembly compiler backend for GNU Guile and a general purpose WASM toolchain";
```
