From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Sun, 16 Feb 2025 11:20:41 +0000
Message-ID: <378332.rc1957302131@nixpkgs.nixlore.dev>
In-Reply-To: <378332.patch.b960901c9a1b@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev> <378332.patch.b960901c9a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#discussion_r1957302131
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -67,7 +59,6 @@ buildDotnetModule rec {
>      maintainers = with lib.maintainers; [ eliandoran ];
>      platforms = lib.platforms.linux;
>      mainProgram = "naps2";
> -    broken = stdenv.hostPlatform.isAarch64;  # Google.Protobuf.Tools dependency fails to build.
> +    broken = stdenv.hostPlatform.isAarch64; # Google.Protobuf.Tools dependency fails to build.

```suggestion

```
