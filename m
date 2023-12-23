From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cinnamon: Unbreak sessionPath option
Date: Sat, 23 Dec 2023 15:35:11 +0000
Message-ID: <276060.c1868316736@nixpkgs.nixlore.dev>
In-Reply-To: <276060@nixpkgs.nixlore.dev>
References: <276060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276060#issuecomment-1868316736
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can again reproduce this :upside_down_face: , looks like this is still GDM + Cinnamon Wayland issue 

So https://gitlab.gnome.org/GNOME/gdm/-/issues/770 suggests that probably cinnamon-session needs fix, trying to make fixes now
