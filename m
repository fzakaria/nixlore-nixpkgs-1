From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Mon, 12 Feb 2024 19:03:06 +0000
Message-ID: <283083.c1939357168@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1939357168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you reproduce this issue without vaapiVdpau? The project is pretty much dead since more than 10 years.
Or without libvdpau-va-gl? That project is code wise dead for 8 years.

I cannot reproduce this issue on intel iGPU, VDPAU_DRIVER=va_gl and with an mp4.
