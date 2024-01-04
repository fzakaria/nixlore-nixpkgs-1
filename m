From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-theme-extra: depends on both gtk2 and gtk3
Date: Thu, 04 Jan 2024 18:38:54 +0000
Message-ID: <277944.c1877581943@nixpkgs.nixlore.dev>
In-Reply-To: <277944@nixpkgs.nixlore.dev>
References: <277944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277944#issuecomment-1877581943
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is no longer part of [gnome-core-shell](https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-45/elements/core/meta-gnome-core-shell.bst), it should have been removed from `gnome.nix` a while ago: https://gitlab.gnome.org/GNOME/gnome-build-meta/-/merge_requests/599
