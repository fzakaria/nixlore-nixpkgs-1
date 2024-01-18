From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ephemeralpg: 3.1 -> 3.3, fix for nixos-update's runner
Date: Thu, 18 Jan 2024 08:53:59 +0000
Message-ID: <281728.rc1457117516@nixpkgs.nixlore.dev>
In-Reply-To: <281728.patch.a4694f4fa83a@nixpkgs.nixlore.dev>
References: <281728@nixpkgs.nixlore.dev> <281728.patch.a4694f4fa83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281728#discussion_r1457117516
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/ephemeralpg/default.nix b/pkgs/development/tools/database/ephemeralpg/default.nix
> @@ -1,10 +1,10 @@
> [...]
>    pname = "ephemeralpg";
> -  version = "3.1";
> +  version = "3.3";
>    src = fetchurl {
> -    url = "http://ephemeralpg.org/code/${pname}-${version}.tar.gz";
> -    sha256 = "1ap22ki8yz6agd0qybcjgs4b9izw1rwwcgpxn3jah2ccfyax34s6";
> +    url = "https://eradman.com/ephemeralpg/code/${pname}-${version}.tar.gz";
> +    sha256 = "02mf0zw7lmb8c9d3fvjb17zikgdi36aaa53h8m17q9kh59yjnm55";

```suggestion
    hash = "sha256-pVQrfSpwJnxCRXAUpZQZsb0Z/wlLbjdaYmhVevgHrgo=";
```
