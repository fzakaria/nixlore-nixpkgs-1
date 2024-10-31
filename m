From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:16:56 +0000
Message-ID: <320599.rc1824126813@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.cec46d3b0693@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.cec46d3b0693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824126813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filament/package.nix b/pkgs/by-name/fi/filament/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  cmakeFlags = [
> +    # https://github.com/isl-org/Open3D/blob/f7161f4949d1a9c2b016899d2f8c7bdbfd6bf6f9/3rdparty/filament/filament_build.cmake#L74C11-L74C50
> +    (lib.cmakeFeature "FILAMENT_OPENGL_HANDLE_ARENA_SIZE_IN_MB" "20")
> +  ];
> +
> +  meta = with lib; {
> +    description = "Filament is a real-time physically based rendering engine for Android, iOS, Windows, Linux, macOS, and WebGL2";

```suggestion
    description = "Real-time physically based rendering engine for Android, iOS, Windows, Linux, macOS, and WebGL2";
```
