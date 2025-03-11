From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Tue, 11 Mar 2025 10:21:43 +0000
Message-ID: <388902.c2713543556@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#issuecomment-2713543556
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We will follow upstream GNOME. See [gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/99](https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/99) for that.

Seems like this is more relevant: https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/277

I guess once this one is merged, we can make it the default, as it would mark the deprecation of the X11 session
