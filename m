From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gxml-0.20.4 serialization test failing with GLib 2.84
Date: Sat, 17 May 2025 19:34:22 +0000
Message-ID: <407969.c2888551929@nixpkgs.nixlore.dev>
In-Reply-To: <407969@nixpkgs.nixlore.dev>
References: <407969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407969#issuecomment-2888551929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to https://gitlab.gnome.org/GNOME/glib/-/commit/dc86ad1925a6f75a4f7bc6ddc8966550a6fed2a5
