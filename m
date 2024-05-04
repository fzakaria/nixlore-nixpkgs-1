From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates 2024-05-04
Date: Sat, 04 May 2024 22:59:47 +0000
Message-ID: <308957.r2039558285@nixpkgs.nixlore.dev>
In-Reply-To: <308957@nixpkgs.nixlore.dev>
References: <308957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308957#pullrequestreview-2039558285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay.

Tweaks mention `schema-dir` fix, which is curious. But looking at the code, the only custom one appears to be for [gnome-shell theme](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/blob/5c0aea30d72b16785412a4b4143282cf9ca5750b/gtweak/tweaks/tweak_group_appearance.py#L148) and [that does not exist](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/blob/5c0aea30d72b16785412a4b4143282cf9ca5750b/gtweak/tweaks/tweak_group_appearance.py#L100-101) so it [falls back to `XDG_DATA_DIRS`](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/blob/5c0aea30d72b16785412a4b4143282cf9ca5750b/gtweak/gsettings.py#L27-33) set by the wrapper. I verified that Shell theme can be changed.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
