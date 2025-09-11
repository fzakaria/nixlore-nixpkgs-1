From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decklink: enabling kernel module causes freezes in firefox + obs
Date: Thu, 11 Sep 2025 19:53:58 +0000
Message-ID: <283669.c3282428167@nixpkgs.nixlore.dev>
In-Reply-To: <283669@nixpkgs.nixlore.dev>
References: <283669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283669#issuecomment-3282428167
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing the `kernel NULL pointer dereference` when loading the blackmagic audio driver `snd_blackmagic-io`.

Running Linux 6.12

EDIT: Trying now blackmagic from unstable; also no success
