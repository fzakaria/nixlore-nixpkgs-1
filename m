From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Fri, 02 May 2025 07:57:09 +0000
Message-ID: <403214.rc2071244028@nixpkgs.nixlore.dev>
In-Reply-To: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev> <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214#discussion_r2071244028
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildPhase = ''
> +    cmake --build .
> +  '';
> +
> +  installPhase = ''
> +    cmake --install . --prefix $out
> +  '';
> +

We actually don't need to specify any of this. The stdenv builder will take care of this.

```suggestion
```
