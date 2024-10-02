From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: adding xdg-desktop-portal-gtk conflicts with GNOME's implementation
Date: Wed, 02 Oct 2024 15:04:41 +0000
Message-ID: <345733.c2388909593@nixpkgs.nixlore.dev>
In-Reply-To: <345733@nixpkgs.nixlore.dev>
References: <345733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345733#issuecomment-2388909593
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes issue if sway, hyprland, other Wayland compositors are enabled with GNOME since we are adding the portal there. https://github.com/NixOS/nixpkgs/pull/342646#issuecomment-2388421583 CC @jtojnar
