From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: 0.56.14 -> 0.56.16
Date: Mon, 18 Mar 2024 23:42:50 +0000
Message-ID: <297008.c2005317146@nixpkgs.nixlore.dev>
In-Reply-To: <297008@nixpkgs.nixlore.dev>
References: <297008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297008#issuecomment-2005317146
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Pantheon side:

- There are [FTBFS with this bump](https://github.com/elementary/notifications/issues?q=FTBFS+with+Vala+0.56.16) (as usual) :upside_down_face: 
- This includes a fix for [vala#1527](https://gitlab.gnome.org/GNOME/vala/-/issues/1527) which is required for us to bump [future Gala](//github.com/elementary/gala/pull/1856#issuecomment-1962747387), but thankfully we don't need to rush (elementary is really under development cycle right now).
