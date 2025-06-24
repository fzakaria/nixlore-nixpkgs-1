From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minhtml: init 0.16.4
Date: Tue, 24 Jun 2025 06:02:31 +0000
Message-ID: <419273.rc2163031486@nixpkgs.nixlore.dev>
In-Reply-To: <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
References: <419273@nixpkgs.nixlore.dev> <419273.patch.987d1657a834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419273#discussion_r2163031486
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minhtml/package.nix b/pkgs/by-name/mi/minhtml/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "minhtml"
> +  ];
> +
> +  meta = {
> +    description = "Minifier for HTML, JavaScript, and CSS";
> +    mainProgram = pname;
> +    homepage = "https://github.com/wilsonzlin/minify-html";
> +    changelog = "https://github.com/wilsonzlin/minify-html/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/wilsonzlin/minify-html/releases/tag/v${finalAttrs.version}";
```
