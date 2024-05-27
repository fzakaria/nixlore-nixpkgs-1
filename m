From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Mon, 27 May 2024 02:01:37 +0000
Message-ID: <314893.c2132515487@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#issuecomment-2132515487
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed some extension names are changed with this PR:
- `gnomeExtensions.floating-dock-2` -> `gnomeExtensions.floating-dock`
- `gnomeExtensions.true-color-window-invert` -> `gnomeExtensions.true-color-invert`
- `gnomeExtensions.volume-scroller-2` -> `gnomeExtensions.volume-scroller`
- `gnomeExtensoins.kernel-indicator` is now unmaintained, and its replacement is taking its name.

These are extensions that were previously renamed due to collisions, but don't need to be renamed now. Should we keep them changed?
