From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] imagemagick: 7.1.1-19 -> 7.1.1-21
Date: Fri, 03 Nov 2023 10:43:19 +0000
Message-ID: <263344.c1792217341@nixpkgs.nixlore.dev>
In-Reply-To: <263344@nixpkgs.nixlore.dev>
References: <263344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263344#issuecomment-1792217341
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we revert again, at least on 23.05? I haven't noticed any mention of urgent or security fixes.

I agree, this seems like the best approach for 23.05.

I've not found any CVEs that seem to apply to ImageMagick 7.1.1-19, but would be great if someone could double check.
