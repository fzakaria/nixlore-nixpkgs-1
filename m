From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: re-sign IPA modules after fixup
Date: Sat, 30 Nov 2024 02:54:49 +0000
Message-ID: <353336.c2508801287@nixpkgs.nixlore.dev>
In-Reply-To: <353336@nixpkgs.nixlore.dev>
References: <353336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353336#issuecomment-2508801287
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the behavior (at least on my device) is that libcamera segfaults after failing to find the IPA proxy so if it already started talking to the camera it makes sense that it'd leave it in a broken state. On my device when libcamera segfaults it also brings down wireplumber and pipewire with it, so if I don't blacklist the kernel module for the camera driver I don't even get any sound!

I'm looking forward to getting this merged so I don't have to recompile webkitgtk on my workstation anymore :)
