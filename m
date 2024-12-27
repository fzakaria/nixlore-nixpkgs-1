From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 27 Dec 2024 03:20:15 +0000
Message-ID: <367695.c2563272547@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2563272547
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova Are you working on anything composable_kernel related? I remember seeing somewhere that `gfx1030` is having build issues on CK and I have the hardware to test it, so I'm currently building it and see if I can fix it.

While I'm at it, I might as well merge the 2-stage CK build into one now that code objects can be compressed, but this change has a much higher chance to clash with your changes so just want to check if you're working on the merging thing, and if so I'll come back to it later.
