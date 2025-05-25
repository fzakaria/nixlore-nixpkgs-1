From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: work around Darwin weirdness
Date: Sun, 25 May 2025 00:57:05 +0000
Message-ID: <382403.c2907534563@nixpkgs.nixlore.dev>
In-Reply-To: <382403@nixpkgs.nixlore.dev>
References: <382403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382403#issuecomment-2907534563
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the root cause of the issue and submitted https://github.com/libarchive/libarchive/pull/2636 which has been merged. I think we should apply it in #409300.
