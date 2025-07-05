From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peazip: Gnome can't find the package's icon and name
Date: Sat, 05 Jul 2025 14:33:24 +0000
Message-ID: <421876.c3039014938@nixpkgs.nixlore.dev>
In-Reply-To: <421876@nixpkgs.nixlore.dev>
References: <421876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421876#issuecomment-3039014938
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auroraanna thanks for following this. I tried to provide a 48x48 png icon at the path: `$out/share/icons/hicolor/48x48/apps/peazip.png` and it makes no difference.

However I see that other gnome apps have svg icons located in: `/run/current-system/sw/share/icons/hicolor/scalable/apps`, peazip is missing from there. I am looking into how to make sure a .svg icon is placed there.
