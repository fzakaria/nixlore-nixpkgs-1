From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animedownloader: Migrate to by-name
Date: Tue, 25 Mar 2025 19:06:23 +0000
Message-ID: <393105.c2752265538@nixpkgs.nixlore.dev>
In-Reply-To: <393105@nixpkgs.nixlore.dev>
References: <393105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393105#issuecomment-2752265538
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should yes, since it doesn't hardcode[^1] the .nix file path.

[^1]: https://github.com/NixOS/nixpkgs/blob/ddf201dc74ec04e3222e13b90088c384c17d836f/pkgs/by-name/an/anime-downloader/update.sh
