From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: FileChooser dialog causes crash when saving
Date: Wed, 06 Dec 2023 12:26:17 +0000
Message-ID: <271991.c1842766578@nixpkgs.nixlore.dev>
In-Reply-To: <271991@nixpkgs.nixlore.dev>
References: <271991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271991#issuecomment-1842766578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this might be fixed in GLib 2.78.2: https://gitlab.gnome.org/GNOME/glib/-/commit/e03abe74572618a58b7ac0d17c9480639e48f080
