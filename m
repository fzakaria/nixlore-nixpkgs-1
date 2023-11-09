From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mixRelease: improve the implementation
Date: Thu, 09 Nov 2023 16:54:16 +0000
Message-ID: <266397.c1804199542@nixpkgs.nixlore.dev>
In-Reply-To: <266397@nixpkgs.nixlore.dev>
References: <266397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266397#issuecomment-1804199542
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general cleanup looks good to me.
Just one comment, be careful when formatting a file. Right now there is an RFC in nixpkgs to decide exactly of the formatting, and the formatter still hasn't been chosen.
Usually formatting commits are not accepted. (that RFC should finish at some point, but it could easily take another 6 months - 1 year.
As to the commits, they are very detailed which is really nice for the review. If you don't mind though, I'll squash them upon merging.
I'm leaving this open for another 24 hours just in case more people want to have a look at it.
