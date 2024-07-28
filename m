From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: cannot take screenshots in AVIF, JXL or WebP
Date: Sun, 28 Jul 2024 07:47:15 +0000
Message-ID: <330125.c2254380754@nixpkgs.nixlore.dev>
In-Reply-To: <330125@nixpkgs.nixlore.dev>
References: <330125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330125#issuecomment-2254380754
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #330056 might solve your webp woes but if you want jxl you'll probably need to override mpv to use ffmpeg-full

Thanks, I didn't know about that solution. I don't mind at all using ffmpeg-full and testing it just now, all the screenshot formats work, including JXL, AVIF, and WebP.

Reading through the topic you linked made me wonder: why is size considered so important? Shouldn't the program working without throwing errors be more important?
