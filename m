From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk_4_1: incorrect rendering
Date: Sun, 22 Dec 2024 21:09:40 +0000
Message-ID: <367378.c2558600865@nixpkgs.nixlore.dev>
In-Reply-To: <367378@nixpkgs.nixlore.dev>
References: <367378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367378#issuecomment-2558600865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stylesheet looks like it comes from GitHub, maybe you are missing `glib-networking`, which is required for TLS support. See also [GIO modules section](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-gio-modules) of the Nixpkgs manual.
