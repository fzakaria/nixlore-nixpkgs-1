From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Mon, 25 Nov 2024 10:38:20 +0000
Message-ID: <355224.rc1856348132@nixpkgs.nixlore.dev>
In-Reply-To: <355224.r2458019022@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev> <355224.r2458019022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1856348132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -10,32 +10,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "kozea";
>      repo = "tinycss2";
>  
> -    # Tag v1.3.0 is missing the actual version number bump.
> -    rev = "bda62b101530588718d931d61bcc343a628b9af9";
> +    rev = "v1.4.0";

```suggestion
    rev = "v${version}";
```
