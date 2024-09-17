From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 11:30:49 +0000
Message-ID: <298944.rc1763072862@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.67b5c21b5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1763072862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +in
> +stdenv.mkDerivation {
> +  name = "webkit";
> +  src = fetchzip {
> +    url = "https://playwright.azureedge.net/builds/webkit/${revision}/webkit-${suffix'}.zip";
> +    stripRoot = false;
> +    sha256 =

```suggestion
    hash =
```
