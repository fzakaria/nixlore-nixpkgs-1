From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: cannot take screenshots in AVIF, JXL or WebP
Date: Fri, 26 Jul 2024 13:10:08 +0000
Message-ID: <330125.c2252733993@nixpkgs.nixlore.dev>
In-Reply-To: <330125@nixpkgs.nixlore.dev>
References: <330125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330125#issuecomment-2252733993
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #330056 might solve your webp woes
but if you want jxl you'll probably need to override mpv to use ffmpeg-full
