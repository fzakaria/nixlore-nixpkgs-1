From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Wed, 27 Mar 2024 09:58:22 +0000
Message-ID: <299174.c2022357701@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2022357701
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > macOS with the same VLC version
> 
> The VLC we provide for MacOS is a precompiled binary. Strange...
> 
> When I reproduced it locally and set `VDPAU_TRACE=1 vlc file`, the video appeared!

Just so im clear, the issue does not happen on macOS with VLC not from nixpkgs. Only on NixOS does the problem happen.
Did you reproduce it on NixOS?
