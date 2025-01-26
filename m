From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: daggerfall-unity: Desktop file is broken
Date: Sun, 26 Jan 2025 19:43:07 +0000
Message-ID: <376877.c2614565149@nixpkgs.nixlore.dev>
In-Reply-To: <376877@nixpkgs.nixlore.dev>
References: <376877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376877#issuecomment-2614565149
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please check the latest version? 

Still no icon, even after reboot. 

> (I'm not really sure how to test this in GNOME.)

You could try `nix build .#daggerfall-unity` and check if link in `./result/share/pixmaps/UnityPlayer.png` actually refers to the right icon.
