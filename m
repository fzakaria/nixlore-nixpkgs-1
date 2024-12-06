From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuberite: init at 0-unstable-2024-09-08
Date: Fri, 06 Dec 2024 11:14:43 +0000
Message-ID: <343336.rc1873094418@nixpkgs.nixlore.dev>
In-Reply-To: <343336.patch.dee396542550@nixpkgs.nixlore.dev>
References: <343336@nixpkgs.nixlore.dev> <343336.patch.dee396542550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343336#discussion_r1873094418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuberite/package.nix b/pkgs/by-name/cu/cuberite/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +  buildInputs = [
> +    lua
> +    perl
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    perl
    python3
  ];
  buildInputs = [
    lua
  ];
```
I am not sure lua is required, the output certainly doesn't depend on it.
