From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: compute DPI properly when Xft options are not used
Date: Thu, 14 Nov 2024 07:04:22 +0000
Message-ID: <350750.c2475567192@nixpkgs.nixlore.dev>
In-Reply-To: <350750@nixpkgs.nixlore.dev>
References: <350750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350750#issuecomment-2475567192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As [discussed on Matrix](https://matrix.to/#/!XQQVyIbcAcHFvzmcTl:nixos.org/$3pNWkXnb5LyNPnWmM-x82o6vzihjGP7h5u5bTd2Tw_M?via=nixos.org&via=matrix.org&via=tchncs.de) the patch was rejected upstream.

I do not think Nixpkgs should become a graveyard for rejected patches, especially ones for compatibility with dead platforms.

According to <https://gitlab.freedesktop.org/xorg/xserver/-/issues/509#note_133424>, neither GTK or XOrg are the appropriate components to solve this anyway.
