From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 20:46:27 +0000
Message-ID: <288134.r1876221376@nixpkgs.nixlore.dev>
In-Reply-To: <288134@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#pullrequestreview-1876221376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need to use the permalink for the patches in the case they get modified. i fixed the first  patch, the others just need to replace `debian/master` with the commit sha. commit sha can be found from the permalink or when looking at the patch can be copied via a button on the upper right.

~if the build still fails on darwin can wither mark it as broken in the`meta` section if you think it could work but just needs some fixes somewhere. or just use `platforms.linux` if you think just linux is the target platform.~ (see previous comment)
