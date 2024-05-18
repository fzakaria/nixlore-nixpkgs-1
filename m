From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 18 May 2024 14:52:27 +0000
Message-ID: <294504.r2064763122@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#pullrequestreview-2064763122
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good mostly. Thanks a lot!
Mostly questions since it got a little hard to follow through with the moving around things eventually.

Btw, another follow-up would be to move psql into its own output (and provide an attribute for that), right? That's something I've been wanting for a while and I'd take care of that eventually :)
