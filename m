From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gnomeExtensions.gsconnect: patch also gsconnect-preferences executable script
Date: Thu, 19 Dec 2024 15:51:43 +0000
Message-ID: <366563.c2554749846@nixpkgs.nixlore.dev>
In-Reply-To: <366563@nixpkgs.nixlore.dev>
References: <366563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366563#issuecomment-2554749846
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not supposed to run that way but it means that glib is missing from `gi_typelib_path`. It is probably not triggered in regular usage because GLib is probably inherited from the ¿gnome-shell process? that launches the preferences programs.
