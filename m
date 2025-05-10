From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sat, 10 May 2025 16:50:31 +0000
Message-ID: <405919.rc2083237456@nixpkgs.nixlore.dev>
In-Reply-To: <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev> <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#discussion_r2083237456
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -77,6 +81,8 @@ buildGoModule rec {
>      # "-X name=value"
>      "-X"
>      "${cliVersionPackage}.version=${version}"
> +    "-X"
> +    "github.com/NVIDIA/nvidia-container-toolkit/internal/info.gitCommit=${src.rev}"

👍
