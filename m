From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] joplin-desktop: fix unpacking on x86_64-darwin with 7zz
Date: Thu, 05 Dec 2024 00:14:42 +0000
Message-ID: <361912.c2518816400@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912#issuecomment-2518816400
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative fix that also works is to set the `-snld` flag on the [7zz tool](https://sourceforge.net/p/sevenzip/discussion/45798/thread/187ce54fb0/#87c4), but I'm not sure that can be done only for the `joplin-desktop` package, so the proposed PR solution is less intrusive.
