From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 19:59:39 +0000
Message-ID: <309327.rc2070731174@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070731174
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  nativeBuildInputs = [
> +    libarchive # To create the .love file (zip format).
> +  ];
> +
> +  nugetDeps = ./deps.json;
> +  projectFile = "sharp/Olympus.Sharp.csproj";
> +  executables = [ ];
> +  installPath = "${placeholder "out"}/lib/${pname}/sharp";

```suggestion
  installPath = "${placeholder "out"}/lib/olympus/sharp";
```
