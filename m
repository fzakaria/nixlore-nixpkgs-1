From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: mic and cam not working on element call
Date: Thu, 12 Jun 2025 16:08:50 +0000
Message-ID: <378794.c2967435896@nixpkgs.nixlore.dev>
In-Reply-To: <378794@nixpkgs.nixlore.dev>
References: <378794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378794#issuecomment-2967435896
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still here under NixOS 25.04.

I don't know if that help but here is the command I use (in .desktop file) to launch Element : 
`element-desktop --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer --ozone-platform=wayland --password-store=gnome-libsecret %u`
