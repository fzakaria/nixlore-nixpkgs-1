From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] yt-dlp: 2023.10.13 -> 2023.11.14
Date: Mon, 11 Dec 2023 07:37:24 +0000
Message-ID: <267565.c1849476382@nixpkgs.nixlore.dev>
In-Reply-To: <267565@nixpkgs.nixlore.dev>
References: <267565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267565#issuecomment-1849476382
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To further talk to myself here: the requests dependency is actually brand new and they initialised their dependency on the "then current" version. So from my perspective, this should run absolutely fine with requests 2.29.
