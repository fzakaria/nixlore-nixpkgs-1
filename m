From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 09:52:59 +0000
Message-ID: <338374.rc1778352025@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.a66adab65d88@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.a66adab65d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778352025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braille-printer-app/package.nix b/pkgs/by-name/br/braille-printer-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "braille-printer-app";
> +  version = "unstable-2022-11-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenPrinting";
> +    repo = pname;

```suggestion
    repo = "braille-printer-app";
```
