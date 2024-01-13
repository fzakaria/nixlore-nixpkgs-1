From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-ffmpeg fails to build: Unknown option "--enable-libaribcaption".
Date: Sat, 13 Jan 2024 11:10:49 +0000
Message-ID: <280645.c1890420280@nixpkgs.nixlore.dev>
In-Reply-To: <280645@nixpkgs.nixlore.dev>
References: <280645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280645#issuecomment-1890420280
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, shouldn't that have broken ffmpeg <6 too?

I don't think so, if jellyfin-ffmpeg would override ffmpeg-5 or -4 it would pass the version of the ffmpeg package, which is lower than 6.1. The problem seems to be that the override of the version is not affecting the scope of the current check, so it uses 6.1.
