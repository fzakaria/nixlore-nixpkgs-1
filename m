From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: 4.5.1 -> 4.6.0
Date: Fri, 20 Oct 2023 17:58:58 +0000
Message-ID: <261791.c1773166969@nixpkgs.nixlore.dev>
In-Reply-To: <261791@nixpkgs.nixlore.dev>
References: <261791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1773166969
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, upstream are disabling them because they deem them bugridden and are tired of CVEs for `tiffcrop` in particular appearing to affect all of libtiff.

Perhaps you're right and we should just let anyone who feels the urgent need to use one of those tools come up with the package when they do so.
