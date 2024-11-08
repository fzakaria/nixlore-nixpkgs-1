From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Fri, 08 Nov 2024 18:36:53 +0000
Message-ID: <340196.c2465507568@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2465507568
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @spikebike setting `LIBVA_DRIVER_NAME="vdpau" ` fixed my Steam client on a similar set up to yours.

What was the issue prior to that fix? There's an ongoing bug with Steam and `steamwebhelper` on my NixOS system (at least) on both Flatpak and native.
