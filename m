From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: no window decoration in Gnome on non NixOS
Date: Wed, 02 Oct 2024 22:42:02 +0000
Message-ID: <345644.c2389808561@nixpkgs.nixlore.dev>
In-Reply-To: <345644@nixpkgs.nixlore.dev>
References: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644#issuecomment-2389808561
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I could understand, with my rather small understanding of nix code, the newest version is adding the `qt6.qtwayland` package, while the version 2.4.6 does not include that.

And sure enough, the older version is running under xwayland, and because of that it works, while the newest version is running natively on wayland, and because Gnome doesn't do window decoration you'll see none in it.
