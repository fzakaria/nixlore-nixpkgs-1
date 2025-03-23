From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Sun, 23 Mar 2025 03:30:31 +0000
Message-ID: <369915.rc2009001524@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2009001524
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  qtWrapperArgs =
> +    let
> +      runtimeLibs =
> +        [
> +          stdenv.cc.cc.lib
> +          glfw
> +          openal
> +          libpulseaudio

```suggestion
          libpulseaudio
          alsa-lib
          libjack2
          pipewire
```
https://github.com/NixOS/nixpkgs/pull/330394
