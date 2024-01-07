From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: init at 2023.12.0
Date: Sun, 07 Jan 2024 12:35:35 +0000
Message-ID: <279341.rc1443997431@nixpkgs.nixlore.dev>
In-Reply-To: <279341.patch.7f0d206fcece@nixpkgs.nixlore.dev>
References: <279341@nixpkgs.nixlore.dev> <279341.patch.7f0d206fcece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279341#discussion_r1443997431
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    rev = version;
> +    hash = "sha256-mbGByw/wgovo81l2LDtDE5p+Mh6aJ5DOcZCNzVfmAtA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  pythonEnv = python311.withPackages( ps: with ps;[ yt-dlp ] );

```suggestion
  pythonEnv = python311.withPackages(ps: with ps; [ yt-dlp ]);
```
