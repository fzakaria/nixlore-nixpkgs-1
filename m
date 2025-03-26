From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 26 Mar 2025 16:58:18 +0000
Message-ID: <393386.c2755106124@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2755106124
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've run into some issues when moving some packages manually from SDL2 to sdl2-compat, mostly minor things, like fullscreen not being on by default on wayland, but also `hedgewars` crashing on `aarch64-linux`

apart from ffmpeg/ffplay (which i tested), none of the affected packages would be mass rebuilds. Yes, i expect things to break - but those can trivially be fixed by pinning SDL2_legacy/.SDL2_classic. Maybe even before 25.05 hits.
