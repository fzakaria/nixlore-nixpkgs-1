From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 21:40:01 +0000
Message-ID: <383191.c2833652478@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833652478
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `pkgs/development/python-modules/clustershell/default.nix`, it's not necessary to pass `makeWrapperArgs`.
Could you confirm this @justinkb? Thanks for you help making sure this module really works.
I think I've tested the module properly this time, with a pure nix shell that does not have ffmpeg in the path.

EDIT: I have verified this with `nix-tree` as well, which shows that `whisperx`'s closure contains ffmpeg.
