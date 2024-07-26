From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable additional encoders
Date: Fri, 26 Jul 2024 18:25:24 +0000
Message-ID: <330056.c2253263920@nixpkgs.nixlore.dev>
In-Reply-To: <330056@nixpkgs.nixlore.dev>
References: <330056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330056#issuecomment-2253263920
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > aom i thought would be redundant as we already have svt-av1 and rav1e
> 
> mpv defaults to that one

right but that doesn't preclude using another av1 encoder (aom is slow so the default is probably suboptimal). anyway i'll take a look at closure size later
