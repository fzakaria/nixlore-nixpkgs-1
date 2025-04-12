From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions/hanabi: add into NixOS
Date: Sat, 12 Apr 2025 05:14:11 +0000
Message-ID: <397236.r2762055103@nixpkgs.nixlore.dev>
In-Reply-To: <397236@nixpkgs.nixlore.dev>
References: <397236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397236#pullrequestreview-2762055103
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello. Thank you for contribution

- Drop appstream, gobject-introspection, shared-mime-info, nodejs, gtk4, libadwaita, pkg-config, wayland, wayland-protocols
- The version should be `1-unstable-2025-04-06`
- Please state why they don't publish on EGO. https://github.com/jeffshee/gnome-ext-hanabi/issues/74

As you know, most of the settings, including mute, don't work. Not sure why 🤧
