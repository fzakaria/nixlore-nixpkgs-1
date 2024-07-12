From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Fri, 12 Jul 2024 13:10:29 +0000
Message-ID: <324444.rc1675861035@nixpkgs.nixlore.dev>
In-Reply-To: <324444.patch.b88906ab32d6@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.patch.b88906ab32d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1675861035
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation/package.nix b/pkgs/by-name/em/emulationstation/package.nix
> @@ -1,31 +1,32 @@
> [...]
> +  libGL,
> +  libGLU,
> +  libvlc,
> +  pkg-config,
> +  rapidjson,
> +  stdenv,
> +  # Configurable options
> +  sources ? callPackage ./sources.nix { },

```suggestion
  _sources ? callPackage ./sources.nix { },
```

Guess it's safe now
