From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: 0.22.1 -> 0.23.1
Date: Tue, 13 May 2025 22:25:18 +0000
Message-ID: <406581.c2878098577@nixpkgs.nixlore.dev>
In-Reply-To: <406581@nixpkgs.nixlore.dev>
References: <406581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406581#issuecomment-2878098577
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage the aarch64 failures are because of [#405646 (comment)](https://github.com/NixOS/nixpkgs/pull/405646#issuecomment-2874411016)?

I just opened https://github.com/NixOS/nixpkgs/pull/406876 to fix the gdal tests. With this cherry-picked, pandera builds for me, both on aarch64-linux and x86_64-linux, for Python 3.12 and 3.13.
