From: "qoh" <qoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian does not work with Electron 25 with `NIXOS_OZONE_WL`
Date: Sat, 24 Feb 2024 19:14:30 +0000
Message-ID: <263764.c1962581930@nixpkgs.nixlore.dev>
In-Reply-To: <263764@nixpkgs.nixlore.dev>
References: <263764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263764#issuecomment-1962581930
X-GitHub-Login: qoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With #290892 merged, obsidian now depends on electron v28. Does that solve this issue?

It does for me. Obsidian from master just starts with NIXOS_OZONE_WL set (also checked DISPLAY unset).
