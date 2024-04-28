From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 22:49:11 +0000
Message-ID: <272526.c2081685826@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081685826
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.mlt.override { ffmpeg = pkgs.ffmpeg_4-full; }` does have libaom-av1. So presumably something isn't working with ffmpeg 6. Reverting to 4 for now is a possible solution but likely has a lot of downsides as well.
