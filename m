From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photonvision: 2024.3.1 -> 2025.2.1
Date: Sun, 16 Nov 2025 13:43:14 +0000
Message-ID: <389159.rc2531966102@nixpkgs.nixlore.dev>
In-Reply-To: <389159.patch.aa7464ae5593@nixpkgs.nixlore.dev>
References: <389159@nixpkgs.nixlore.dev> <389159.patch.aa7464ae5593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389159#discussion_r2531966102
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
> @@ -3,25 +3,25 @@
> [...]
>          url = "https://github.com/PhotonVision/photonvision/releases/download/v${version}/photonvision-v${version}-linuxx64.jar";
> -        hash = "sha256-t9drkGFA3IurZqWAkzEaONVJkp5JHMEFBBW50r+SD68=";
> +        hash = "sha256-yEb6GCt29DjZNDsIqDvF/AiCw3QVMxUFKQM22OlMl7Q=";
>        };
>        "aarch64-linux" = fetchurl {
>          url = "https://github.com/PhotonVision/photonvision/releases/download/v${version}/photonvision-v${version}-linuxarm64.jar";
> -        hash = "sha256-ninCVxse0x6lBA2NL3kwMeuHAeNzSa9rdP2dnmMNFgc=";
> +        hash = "sha256-mNQk8gaTASsmyJUpLLIbG7QRMjbdSN2LMCXx6j3gbCU=";

@flashrun24 Do you know what happened here? The hash had to be updated to match in https://github.com/NixOS/nixpkgs/pull/461902
