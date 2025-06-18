From: "fgrsnau" <fgrsnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: enable svt-av1 on aarch64
Date: Wed, 18 Jun 2025 20:09:29 +0000
Message-ID: <406578.c2985556260@nixpkgs.nixlore.dev>
In-Reply-To: <406578@nixpkgs.nixlore.dev>
References: <406578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406578#issuecomment-2985556260
X-GitHub-Login: fgrsnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on running ffmpeg via `nix-shell -p 'ffmpeg.override { withSvtav1 = true; }'` on a MacBook M2 (arm64). Building the package and encoding a AV1 video with `ffmpeg -i input.mkv -c:v libsvtav1 output.mkv` works reliably.
