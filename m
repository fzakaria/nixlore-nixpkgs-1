From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Thu, 02 Nov 2023 22:40:12 +0000
Message-ID: <264957.r1711359637@nixpkgs.nixlore.dev>
In-Reply-To: <264957@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#pullrequestreview-1711359637
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

New version does not launch (on wayland at least) due to not finding libwayland.so. Since it uses winit, it probably should have the X11 and Wayland libs patched into its rpath like alacritty does (which also uses winit).
