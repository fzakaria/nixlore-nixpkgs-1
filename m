From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-panel: unstable-2023-09-22 -> unstable-2023-11-13
Date: Thu, 09 Nov 2023 18:15:07 +0000
Message-ID: <266378.rc1388408081@nixpkgs.nixlore.dev>
In-Reply-To: <266378.patch.24f42e92a708@nixpkgs.nixlore.dev>
References: <266378@nixpkgs.nixlore.dev> <266378.patch.24f42e92a708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266378#discussion_r1388408081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-panel"

I find this quite a bit less readable than having "--set", the key, and the value on one line.
