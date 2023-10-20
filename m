From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 2.1 -> 2.1.2
Date: Fri, 20 Oct 2023 20:45:46 +0000
Message-ID: <261441.r1690880627@nixpkgs.nixlore.dev>
In-Reply-To: <261441@nixpkgs.nixlore.dev>
References: <261441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261441#pullrequestreview-1690880627
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

However, I need to run TeXmacs with `QT_SCREEN_SCALE_FACTORS=1` otherwise the fonts look terrible (see <http://forum.texmacs.cn/t/struggling-with-texmacs-on-4k-screen-under-linux/320/12>).

I don't know if it is just me, but do you think we ought to just include this environment variable as part of this wrapper?

Reviewed-by: roconnor <roconnor@users.noreply.github.com>
