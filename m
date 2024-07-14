From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ffmpeg_5: drop
Date: Sun, 14 Jul 2024 07:38:59 +0000
Message-ID: <326618.c2227228059@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618#issuecomment-2227228059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized I forgot to update the hash when bumping `python3Packages.av`. Classic Nix moment 🙃

Fixed that and the release notes conflict. I‘m busy building Chromiums for the `ffmpeg_4` reduction right now, so I probably won‘t rebase back to `master` and run a `nixpkgs-review` for the hundreds of Python packages again until overnight.
