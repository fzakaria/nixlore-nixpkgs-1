From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-23.11] glib: 2.78.4 -> 2.78.6
Date: Fri, 10 May 2024 07:57:38 +0000
Message-ID: <309957.c2104127187@nixpkgs.nixlore.dev>
In-Reply-To: <309957@nixpkgs.nixlore.dev>
References: <309957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309957#issuecomment-2104127187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in the [unstable branch](https://github.com/NixOS/nixpkgs/pull/309952), this introduces a regression, so .6 is needed: https://gitlab.gnome.org/GNOME/glib/-/compare/2.78.5...2.78.6 (And [gnome-shell cherry-pick](https://discourse.gnome.org/t/security-fixes-for-signal-handling-in-gdbus-in-glib/20882) to `release-23.11` branch.)
