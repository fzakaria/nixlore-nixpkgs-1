From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Sat, 10 May 2025 09:46:05 +0000
Message-ID: <405612.rc2083090139@nixpkgs.nixlore.dev>
In-Reply-To: <405612.patch.e3e9b3303460@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev> <405612.patch.e3e9b3303460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#discussion_r2083090139
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json

Could you also please reorder the commits so that pano extraction & update is before the `gnomeExtensions` bump (so the commit does not break evaluation). Ideally, the sorting would also come before the `gnomeExtensions` so that the collisions do not jump around in that commit.
