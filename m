From: "DominikSerafin" <DominikSerafin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Thu, 08 Oct 2026 16:59:57 +0000
Message-ID: <365287.c6064937059@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-6064937059
X-GitHub-Login: DominikSerafin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Flatpak version, so not sure if it'll play nicely with NixOS/Sway, but setting either or both `QT_QPA_PLATFORMTHEME=kde QT_STYLE_OVERRIDE=Breeze` (or other style) solved the same issue for me.

Some potential solutions here as well:
- https://wiki.archlinux.org/title/Qt#Styles_in_Qt_5
- https://wiki.archlinux.org/title/Uniform_look_for_Qt_and_GTK_applications
