From: "gcoremans" <gcoremans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pixman (`armv7l` cross)
Date: Sat, 07 Dec 2024 16:57:04 +0000
Message-ID: <359616.c2525244789@nixpkgs.nixlore.dev>
In-Reply-To: <359616@nixpkgs.nixlore.dev>
References: <359616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359616#issuecomment-2525244789
X-GitHub-Login: gcoremans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should fix it, the upstream issue is https://gitlab.freedesktop.org/pixman/pixman/-/issues/96 and the upstream fixing MR is https://gitlab.freedesktop.org/pixman/pixman/-/merge_requests/100 (I just ran into this myself)
