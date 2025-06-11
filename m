From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Wed, 11 Jun 2025 17:54:27 +0000
Message-ID: <414778.rc2140765582@nixpkgs.nixlore.dev>
In-Reply-To: <414778.rc2136567667@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev> <414778.rc2136567667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#discussion_r2140765582
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -90,13 +90,15 @@ let
>        gimp3 = linux;
>        gpu-screen-recorder = linux;
>        gst_all_1.gst-plugins-bad = linux;
> +      kdenlive = linux;

Where am I supposed to add it to get it built by hydra ?
