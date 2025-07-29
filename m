From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Tue, 29 Jul 2025 04:24:03 +0000
Message-ID: <402179.c3130631610@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3130631610
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER: Sorry again to hear about your situation. Hopefully your health will get better soon!

@entropie: Just FYI, here is another workaround:

``
nix run github:nmouha/nixpkgs/patch-1#yt-dlp -- -vU --write-auto-sub --sleep-requests 0.75 --sleep-subtitles 5 --convert-subs srt -o "%(id)s.%(ext)s" --skip-download --no-mtime --no-playlist --sub-lang en "https://www.youtube.com/watch?v=hCQCP-5g5bo"
``
