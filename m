From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Mon, 04 Dec 2023 16:44:18 +0000
Message-ID: <271313.c1839042546@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1839042546
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yt-dlp is using the top level unpatched ffmpeg by default. You could either redefine ffmpeg with the patch in an overlay, or use `(yt-dlp.override { ffmpeg = patched-ffmpeg; })`

Oh right... 😅 Thank you!
