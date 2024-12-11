From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spytrap-adb: init at 0.3.3
Date: Wed, 11 Dec 2024 03:27:02 +0000
Message-ID: <362940.rc1879279191@nixpkgs.nixlore.dev>
In-Reply-To: <362940.patch.a9cbefabf37d@nixpkgs.nixlore.dev>
References: <362940@nixpkgs.nixlore.dev> <362940.patch.a9cbefabf37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362940#discussion_r1879279191
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spytrap-adb/package.nix b/pkgs/by-name/sp/spytrap-adb/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-CL+MxSzHpOq2MXmsaa9sipQZ06Kkzy4r1eFjUrPSj1E=";
> +  };
> +
> +  cargoHash = "sha256-Utg3ds0nGAUjBfuEjGfkohkmssKIZT1NiH9hiFnW4ps=";
> +
> +  SPYTRAP_ADB_BINARY = "${android-tools}/bin/adb";

```suggestion
  env.SPYTRAP_ADB_BINARY = "${android-tools}/bin/adb";
```
