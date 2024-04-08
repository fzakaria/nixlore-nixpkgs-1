From: "vigneshpai2003" <vigneshpai2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yaru theme broken on nixos-unstable
Date: Mon, 08 Apr 2024 19:02:48 +0000
Message-ID: <302296.c2043467857@nixpkgs.nixlore.dev>
In-Reply-To: <302296@nixpkgs.nixlore.dev>
References: <302296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302296#issuecomment-2043467857
X-GitHub-Login: vigneshpai2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out the problem was cause by the package `yaru-theme` that provides the Yaru gnome shell theme, this is what seems to be 'broken', disabling this theme yields the expected Adwaita theme with everything working.

My guess is that the following commit: https://github.com/NixOS/nixpkgs/commit/51adef6fc88c061726ac9f93e52c57f45da1ee81 is what broke stuff.
