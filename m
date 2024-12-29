From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Sun, 29 Dec 2024 22:31:42 +0000
Message-ID: <359102.rc1899202225@nixpkgs.nixlore.dev>
In-Reply-To: <359102.patch.0817d73bb762@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.patch.0817d73bb762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1899202225
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-docs/package.nix b/pkgs/by-name/cr/craft-docs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "craft-docs";
> +  version = "2.8.8";
> +
> +  src = fetchurl {
> +    name = "Craft.dmg";
> +    url = "https://res.craft.do/native/sparkle/Craft.dmg";
> +    hash = "sha256-5IlzPLzUZmMFEyL2tNDXjvb86/CW4dscVzbnNipKrek=";

```suggestion
    hash = "sha256-M2NBmssSgGJxEx+T2nZ6pMiPFPbcJCuBK3r0frOJRHI=";
```
You really need an archived URL. Otherwise this package will break all the time. (I can "archive" it on my site if you don't like the Internet Archive.)
