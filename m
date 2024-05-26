From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Sun, 26 May 2024 09:03:25 +0000
Message-ID: <302635.c2132144613@nixpkgs.nixlore.dev>
In-Reply-To: <302635@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#issuecomment-2132144613
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for looking into it!  It looks like MacPorts has the same patch, so we can fetch it from there:

https://github.com/macports/macports-ports/blob/master/x11/openmotif/files/wcs-functions.patch
