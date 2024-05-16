From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Thu, 16 May 2024 02:39:52 +0000
Message-ID: <311411.c2113907776@nixpkgs.nixlore.dev>
In-Reply-To: <311411@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2113907776
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to get it into `24.05`.

Probably won't happen unless backported. The last staging-next iteration was merged a few days ago. 

I wonder if this should be targeting master branch though, it doesn't cause _that many_ rebuilds.
