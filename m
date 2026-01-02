From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 18:00:14 +0000
Message-ID: <368431.c3705930543@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#issuecomment-3705930543
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that Game Boy / Game Boy Color games do not launch. It [seems](https://gitlab.gnome.org/World/highscore/-/tree/main/build-aux/flatpak/cores) that Highscore is now using [`sameboy`](https://github.com/highscore-emu/SameBoy) instead of `mgba` for GB/GBC. (It still uses `mgba` for Game Boy Advanced)
