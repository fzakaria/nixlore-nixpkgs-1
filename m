From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sat, 28 Jun 2025 21:01:51 +0000
Message-ID: <418925.rc2173524369@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.4276e92b4f45@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.4276e92b4f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2173524369
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -558,6 +558,7 @@ mapAliases ({
>    pyhiveapi = pyhive-integration; # Added 2025-02-22
>    pyhs100 = throw "pyhs100 has been removed in favor of python-kasa."; # added 2024-01-05
>    pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
> +  pyliblo = throw "pyliblo is unmaintained upstreamed and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23

```suggestion
  pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
```
