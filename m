From: "kranich" <kranich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 55 -> 56
Date: Mon, 04 Dec 2023 16:51:52 +0000
Message-ID: <269668.c1839058095@nixpkgs.nixlore.dev>
In-Reply-To: <269668@nixpkgs.nixlore.dev>
References: <269668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269668#issuecomment-1839058095
X-GitHub-Login: kranich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iclanzan I do not get any errors in the Extensions app with gsconnect 56. I have also checked that there is no `/usr/local/share/glib-2.0/schemas/gschemas.compiled` on my machine; in fact, there is no `/usr/local`. Could it be that you have a version of the extension installed at `~/.local/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/` via Gnome shell browser extension that does not have the NixOS paths?
