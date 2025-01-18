From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vintagestory: 1.19.9 -> 1.20.0
Date: Sat, 18 Jan 2025 22:32:10 +0000
Message-ID: <374786.rc1921254786@nixpkgs.nixlore.dev>
In-Reply-To: <374786.patch.b2a497b826b3@nixpkgs.nixlore.dev>
References: <374786@nixpkgs.nixlore.dev> <374786.patch.b2a497b826b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374786#discussion_r1921254786
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -21,11 +21,11 @@
> [...]
>    pname = "vintagestory";
> -  version = "1.19.8";
> +  version = "1.20.0";
>  
>    src = fetchurl {
>      url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
> -    hash = "sha256-R6J+ACYDQpOzJZFBizsQGOexR7lMyeoZqz9TnWxfwyM=";
> +    sha256 = "1dim5kx3n05ngh00ks7cyjk1a1w31k6cwfvbx9nm2vhgn64n75r0";

Seconding. Here's a working hash with 1.20.1:
```suggestion
    hash = "sha256-FXguajZ/sKDbUEwkwnjBJcpz5jcM1rrVzqTLXn6TS1M=";
```
