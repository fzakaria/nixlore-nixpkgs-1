From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: init at 3.17.3
Date: Fri, 08 Mar 2024 12:34:42 +0000
Message-ID: <294059.c1985616544@nixpkgs.nixlore.dev>
In-Reply-To: <294059@nixpkgs.nixlore.dev>
References: <294059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294059#issuecomment-1985616544
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the error I can't access the menu. Only option I have is try again button.

Ok basically it's not an auto-update issue (I tried turning auto-update on and the program still worked for me).

If the program can't find `yt-dlp` then it tries to download it from the internet. Weirdly your build can't find `yt-dlp` and it also can't access the internet. Something very strange is going on. Are you on linux x86? Many thanks!
