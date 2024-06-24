From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Mon, 24 Jun 2024 08:21:23 +0000
Message-ID: <320799.c2185899304@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2185899304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was what someone on Matrix reported.

I just tried enabling `terminate:ctrl_alt_bksp` and it indeed appears to break `Ctrl`+`Backspace` in `gtk{3,4}-demo-application` on Wayland session (both using `wayland` input method). The keyboard shortcut deletes one word just fine in GNOME Shell UI (search).

The same works in X session (thought my X computer is using `ibus` so not sure if it work in default input method).
