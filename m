From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Mon, 13 Nov 2023 21:39:05 +0000
Message-ID: <262462.c1809170169@nixpkgs.nixlore.dev>
In-Reply-To: <262462@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#issuecomment-1809170169
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running this locally, it seems to work fine, at least for fonts (I can see my system fonts in Inkscape without the bindfs workaround). cursors though seems to work in some apps, and fallback to a black cursor in Gtk3+ ones, not sure if something with this patch or my local config (KDE, cursors set in Plasma and Gtk configs to Oxygen White)

Does the bindfs workaround have the same behavior? If no, what is the output of `flatpak --user override --show`?
