From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qttools
Date: Sun, 23 Feb 2025 08:04:03 +0000
Message-ID: <383932.c2676693034@nixpkgs.nixlore.dev>
In-Reply-To: <383932@nixpkgs.nixlore.dev>
References: <383932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383932#issuecomment-2676693034
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested again on commit `5337a23804fa`

interesting that commit seems OK for me as well. I tried to bisect to see if it got fixed recently but that got me into the staging weeds, and I don't see any obvious candidates in there. Let's see if it stays fixed for a while and, if so, close this.
