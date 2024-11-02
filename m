From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uesave: init at 0.5.0
Date: Sat, 02 Nov 2024 04:31:10 +0000
Message-ID: <312965.rc1826476945@nixpkgs.nixlore.dev>
In-Reply-To: <312965.patch.c42f38cf542b@nixpkgs.nixlore.dev>
References: <312965@nixpkgs.nixlore.dev> <312965.patch.c42f38cf542b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312965#discussion_r1826476945
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uesave/package.nix b/pkgs/by-name/ue/uesave/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-9gOOSLejVfR1KJMhcNuKDkuTOvPC6sNG8xQOZlt8NxI=";
> +  };
> +
> +  cargoHash = "sha256-U6RzSS2j6FK70OHlmWmHZZYT3UB0+Hi+uLofLy+XtGQ=";
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "Library for reading and writing Unreal Engine save files (commonly referred to as GVAS).";

```suggestion
    description = "Reading and writing Unreal Engine save files (commonly referred to as GVAS)";
```

While itself is a library, this package isn't used as a library.
