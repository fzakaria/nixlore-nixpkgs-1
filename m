From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions/hanabi: add into NixOS
Date: Sat, 12 Apr 2025 21:40:54 +0000
Message-ID: <397236.c2799048686@nixpkgs.nixlore.dev>
In-Reply-To: <397236@nixpkgs.nixlore.dev>
References: <397236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397236#issuecomment-2799048686
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello. Thank you for contribution
> 
>     * Drop appstream, gobject-introspection, shared-mime-info, nodejs, gtk4, libadwaita, pkg-config, wayland, wayland-protocols
> 
>     * The version should be `1-unstable-2025-04-06`
> 
>     * Please state why they don't publish on EGO. [Release in extensions.gnome.org jeffshee/gnome-ext-hanabi#74](https://github.com/jeffshee/gnome-ext-hanabi/issues/74)
> 
> 
> As you know, most of the settings, including mute, don't work. Not sure why 🤧

gtk is needed or else stenciling won't work (the animated background will be on top of everything)
