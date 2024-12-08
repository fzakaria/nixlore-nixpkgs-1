From: "y941" <y941@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subtitle Composer fails to build
Date: Sun, 08 Dec 2024 08:42:31 +0000
Message-ID: <358765.c2525542530@nixpkgs.nixlore.dev>
In-Reply-To: <358765@nixpkgs.nixlore.dev>
References: <358765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358765#issuecomment-2525542530
X-GitHub-Login: y941
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before they deliver a new release with the relevant fixes upstream, you can try building it with an older version of FFmpeg that still supports the deprecated API.
```nix
subtitlecomposer.override { ffmpeg = pkgs.ffmpeg_6; }
```
