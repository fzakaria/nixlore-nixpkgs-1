From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Mon, 09 Jun 2025 21:55:43 +0000
Message-ID: <414778.rc2136567667@nixpkgs.nixlore.dev>
In-Reply-To: <414778.patch.f5e7f9cd0798@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev> <414778.patch.f5e7f9cd0798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#discussion_r2136567667
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -90,13 +90,15 @@ let
>        gimp3 = linux;
>        gpu-screen-recorder = linux;
>        gst_all_1.gst-plugins-bad = linux;
> +      kdenlive = linux;

Not a top-level attribute
