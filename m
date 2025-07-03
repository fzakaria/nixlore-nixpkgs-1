From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Thu, 03 Jul 2025 14:18:40 +0000
Message-ID: <421115.c3032454117@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3032454117
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like the wrong way around for multiple reasons

* The patches makes the software more correct than before (it's about warnings altogether). It works with GCC14
* The conditions should be removed at some point, requiring time of a contributor

We don't have much time pressure so just going via staging seems easy now.
