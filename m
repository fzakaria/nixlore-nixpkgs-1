From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 14:59:38 +0000
Message-ID: <397333.c2790032639@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2790032639
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The option to set would be -Dsysconfdir=/etc, but the build actually installs a file there (/etc/mpv/encoding-profiles.conf)

There's also a prefix, which could be set to `$out` (assuming it's not already set by some hook).
