From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: 0.9.8-r16 -> 0.9.8-r16-unstable-2023-07-21
Date: Fri, 31 Jan 2025 21:23:46 +0000
Message-ID: <371676.c2628422952@nixpkgs.nixlore.dev>
In-Reply-To: <371676@nixpkgs.nixlore.dev>
References: <371676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371676#issuecomment-2628422952
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: i've tested unstable-2023 but for some reason it stops with "Could not create download: Could not find any trackers". not sure what is wrong here. I've also tried to apply https://github.com/jesec/libtorrent/commit/ed30d713e06dbe14edffd3afdf465d67ad69174f but rtorrent already fails to build while the patch is for libtorrent only.

@kannibalox do you by any chance have a link to your custom version of rtorrent as a nix file?
