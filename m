From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 12:31:23 +0000
Message-ID: <307095.c2080545250@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2080545250
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This maybe related: https://discourse.nixos.org/t/tor-browser-13-0-14-breaks-gtk-file-picker/43976

Reverting 288f6637a3444a73bba0ed5fda2fab85f1aab1db allows saving on xorg. So something definitely broke with 13.0.14.

But I also need to revert 13b960421046ae9839afda8167a761cc35e86bef to save on wayland
