From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.screensaver-asteroids: init at 20.2.0
Date: Sat, 31 May 2025 14:09:56 +0000
Message-ID: <326043.c2925229540@nixpkgs.nixlore.dev>
In-Reply-To: <326043@nixpkgs.nixlore.dev>
References: <326043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326043#issuecomment-2925229540
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just thought of it after replying, I don't know if it works with `kodi-gbm` since I can't really get it to run on the machines I got available at the moment. just testing `kodi --windowing=gbm` with `nix shell .#{kodi-gbm,kodiPackages.screensaver-asteroids}` doesn't work for me, at least. but I think it's an NVIDIA issue on my end.
