From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Sun, 06 Jul 2025 01:57:17 +0000
Message-ID: <422800.rc2187889019@nixpkgs.nixlore.dev>
In-Reply-To: <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev> <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#discussion_r2187889019
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -28,41 +28,50 @@
> [...]
>    cef = cef-binary.overrideAttrs (oldAttrs: {
> -    version = "120.1.10";
> +    version = "135.0.17";
>      __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
> -    gitRevision = "3ce3184";
> -    chromiumVersion = "120.0.6099.129";
> +    gitRevision = "cbc1c5b";
> +    chromiumVersion = "135.0.7049.52";

Maybe it's worth it if we put a comment here explaining that this information needs to [follow upstream](https://github.com/Almamu/linux-wallpaperengine/blob/be0fc25e72203310f268221a132c5d765874b02c/CMakeLists.txt#L47)
