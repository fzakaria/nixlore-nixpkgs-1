From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Sun, 17 Nov 2024 17:27:46 +0000
Message-ID: <356535.c2481393052@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2481393052
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After i updated my server today

Updated from what to what? Did the jellyfin version change? I see mention of a [similar issue here](https://github.com/jellyfin/jellyfin/issues/12076) that seems related to opencl versions, so perhaps other library versions included in your update are responsible for this regression.

(Disclaimer: I'd find it hard to help much with the specific issue, not having a suitable Linux host available.)
