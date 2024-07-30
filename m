From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set custom fonts in NixOS 24.05 / Gnome 46 because Gnome can't locate the fonts
Date: Tue, 30 Jul 2024 17:00:37 +0000
Message-ID: <331103.c2258807315@nixpkgs.nixlore.dev>
In-Reply-To: <331103@nixpkgs.nixlore.dev>
References: <331103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331103#issuecomment-2258807315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `font-name` setting needs to include font size:

https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/blob/af331306e60f8d3d15be7af7161f33e950f16787/schemas/org.gnome.desktop.interface.gschema.xml.in#L129
