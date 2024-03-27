From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Wed, 27 Mar 2024 03:20:45 +0000
Message-ID: <299174.c2021851405@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2021851405
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> macOS with the same VLC version

The VLC we provide for MacOS is a precompiled binary.  Strange...

When I reproduced it locally and set `VDPAU_TRACE=1 vlc file`, the video appeared!
