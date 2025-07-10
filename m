From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg-full: migrate from libmfx to libvpl
Date: Thu, 10 Jul 2025 14:10:08 +0000
Message-ID: <424061.c3057627207@nixpkgs.nixlore.dev>
In-Reply-To: <424061@nixpkgs.nixlore.dev>
References: <424061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424061#issuecomment-3057627207
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `intel-media-sdk` can probably be dropped from sunshine -- looks like upstream dropped it over a year ago [here](https://github.com/LizardByte/Sunshine/pull/2681).
