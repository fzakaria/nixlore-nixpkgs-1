From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace wrapGAppsHook with wrapGAppsHook4 for gtk4 apps
Date: Fri, 05 Apr 2024 15:03:02 +0000
Message-ID: <301865.c2040035359@nixpkgs.nixlore.dev>
In-Reply-To: <301865@nixpkgs.nixlore.dev>
References: <301865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301865#issuecomment-2040035359
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build gnome.gnome-sound-recorder

I imagine this needs either `gnome.post_install()` or `gtk-update-icon-cache` → `gtk4-update-icon-cache` :upside_down_face:
