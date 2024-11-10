From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 08:39:59 +0000
Message-ID: <354936.c2466642119@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466642119
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch enables `libxml` and depends on `glslang`. Fedora enables `chromaprint`, `libxml`, `libzvbi`, `shaderc`, and `libplacebo`. I think we could throw all of those in our main variant.
