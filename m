From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 20:25:48 +0000
Message-ID: <379702.rc1957407096@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.f045d50d4e3b@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.f045d50d4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957407096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontBuild = true;
> +  installFlags = "PREFIX=$(out)";
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Slang shaders for use with RetroArch's shader system";
> +    homepage = "https://libretro.com";

```suggestion
    homepage = "https://github.com/libretro/slang-shaders";
```
