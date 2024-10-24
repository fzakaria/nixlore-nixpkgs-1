From: "spikebike" <spikebike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Thu, 24 Oct 2024 11:09:06 +0000
Message-ID: <340196.c2434979265@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2434979265
X-GitHub-Login: spikebike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the LIBVA_DRIVER_NAME="vdpau" fixed this for google-chrome and signal-desktop for me.  For me this problem was caused on an ubuntu 24.04 system with a 7800XT.  All was fine until I installed AMD's ROCm.
