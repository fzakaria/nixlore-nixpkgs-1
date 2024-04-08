From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix GTK4 apps relying on gtk-update-icon-cache
Date: Mon, 08 Apr 2024 18:00:09 +0000
Message-ID: <302605.c2043347452@nixpkgs.nixlore.dev>
In-Reply-To: <302605@nixpkgs.nixlore.dev>
References: <302605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302605#issuecomment-2043347452
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexshpilkin It's fixed with this patch: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/parlatype/default.nix#L61. And it's better to fix it upstream with such a patch: https://gitlab.gnome.org/GNOME/swell-foop/-/merge_requests/34. The script expects the gtk3 is installed.
