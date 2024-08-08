From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yewtube: runtime failure
Date: Thu, 08 Aug 2024 18:44:20 +0000
Message-ID: <326862.c2276444371@nixpkgs.nixlore.dev>
In-Reply-To: <326862@nixpkgs.nixlore.dev>
References: <326862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326862#issuecomment-2276444371
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does use yt-dlp. However I think the issue is the [youtube-search-python](https://github.com/alexmercerind/youtube-search-python) dependency, which is sadly [unmaintained](https://github.com/alexmercerind/youtube-search-python/issues/189). Yewtube can't get to the point where it calls yt-dlp because it fails at the search stage.

The yewtube maintainer expressed their opinion about youtube-search-python here: https://github.com/mps-youtube/yewtube/issues/1040#issuecomment-1411420138

So it looks like it might get fixed at some point
