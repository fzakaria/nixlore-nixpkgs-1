From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio no window and fails to screen capture on Wayland after update to Qt 6.7.0
Date: Sun, 28 Apr 2024 17:06:15 +0000
Message-ID: <307271.c2081557453@nixpkgs.nixlore.dev>
In-Reply-To: <307271@nixpkgs.nixlore.dev>
References: <307271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307271#issuecomment-2081557453
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried rebuilding the first broken commit and it works now. So it seems like there was a temporary incompatibility between GNOME or some other part of the system that was causing trouble. With my latest GNOME, KDE or Sway all versions of OBS that I have tried seem to work.

I'm too lazy to bisect the change that fixed it but it seems that this issue is resolved.
