From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 24 Mar 2025 23:22:34 +0000
Message-ID: <386514.c2749613877@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2749613877
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got stuck with Orca, I eventually gave up and decided to use the old version instead ‒ I believe it's an issue on my side (trying to use an up-to-date `gst-python` with an up-to-date GStreamer) and not in the derivation.

Anyway, behold:

![GNOME Control Center displaying GNOME 48](https://github.com/user-attachments/assets/5b456565-8efa-4c26-a96a-e8d884aa4e31)

The new Inter-based [Adwaita fonts](https://gitlab.gnome.org/GNOME/adwaita-fonts) are missing (update: in part because I didn't notice [they're already on Nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ad/adwaita-fonts/package.nix)), but everything else just works!
