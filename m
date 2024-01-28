From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.gnome.gnome-settings-daemon: allow disabling of arbitrary plugins
Date: Sun, 28 Jan 2024 15:24:23 +0000
Message-ID: <284118.c1913632915@nixpkgs.nixlore.dev>
In-Reply-To: <284118@nixpkgs.nixlore.dev>
References: <284118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284118#issuecomment-1913632915
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People can just apply the patches to `gnome.gnome-settings-daemon` using an [overlay](https://nixos.wiki/wiki/Overlays#Overriding_a_package_inside_a_scope) in their own config.
