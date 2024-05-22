From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Wed, 22 May 2024 21:30:51 +0000
Message-ID: <304349.c2125787440@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#issuecomment-2125787440
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ki.log](https://github.com/NixOS/nixpkgs/files/15408892/ki.log)
[sublime-music.log](https://github.com/NixOS/nixpkgs/files/15408895/sublime-music.log)

sublime-music might not be compatible with this mpv version. Root cause seems to be `ValueError: ('Invalid value for mpv parameter', -4, (<MpvHandle object at 0x7fffe988b1d0>, <mpv.LP_MpvNode object at 0x7fffe988bd10>, <mpv.LP_MpvNode object at 0x7fffe988bc80>))`

`ki` has many failed tests.

Edit:
When building off commit 9217de2956fe643360aa2ca846a0bce99ef89416 (current parent commit), ki fails to build, while sublime-music builds fine. So from the two, only the latter was broken by this PR.
