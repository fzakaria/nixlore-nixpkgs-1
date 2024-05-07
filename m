From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `libdevil` on `x86_64-darwin`
Date: Tue, 07 May 2024 10:07:33 +0000
Message-ID: <309078.c2097933958@nixpkgs.nixlore.dev>
In-Reply-To: <309078@nixpkgs.nixlore.dev>
References: <309078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309078#issuecomment-2097933958
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with nix-tree on Darwin, and used its search function. There's no dependency on `avisynthplus` from `jellyfin-ffmpeg` on Darwin due to this line: https://github.com/NixOS/nixpkgs/blob/5132ef795eb8e01250b20f439ca817d33ad470d0/pkgs/development/libraries/ffmpeg/generic.nix#L43
