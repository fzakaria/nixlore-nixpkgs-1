From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Fri, 06 Sep 2024 17:51:53 +0000
Message-ID: <340125.c2334553171@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334553171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know we can expect a few hotfixes soon, thanks for linking those P0 issues!


> It is highly unlikely that the updater could mess the files in `/nix/store`. The files inside the store are set to be immutable, so unless the updater remove this (that I find highly unlikely), the updater can't overwrite the files and will probably fail.

I know that velopack (or anything other than nix builders) can't write to `/nix/store`, I'm worried about about the game not starting due to the update failing.
Take discord for example, by default it [doesn't let you use the app if you don't have the latest version](https://wiki.nixos.org/wiki/Discord#Discord_wants_latest_version), I've seen this frustrating message many times on other distros, and in that case and this case the user can't really update the application.
