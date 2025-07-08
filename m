From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ace: 7.0.11 -> 8.0.4
Date: Tue, 08 Jul 2025 02:10:04 +0000
Message-ID: <420816.rc2191331918@nixpkgs.nixlore.dev>
In-Reply-To: <420816.patch.28fcb107841a@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev> <420816.patch.28fcb107841a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816#discussion_r2191331918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycm-cmake-modules/package.nix b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  meta = {
> +    description = "Collection of various useful CMake modules";

```suggestion
    description = "Collection of CMake modules for build maintenance";
```

Drops subjective/vague language in description.
