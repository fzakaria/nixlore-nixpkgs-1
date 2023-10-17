From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils 1.7 is broken
Date: Tue, 17 Oct 2023 07:26:26 +0000
Message-ID: <261394.c1765823063@nixpkgs.nixlore.dev>
In-Reply-To: <261394@nixpkgs.nixlore.dev>
References: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394#issuecomment-1765823063
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at upstream dev branch I'm not seeing anything related to it: https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/log/?h=dev

If we go the downgrade way, we need to patch CVE-2023-33551 and CVE-2023-33552.


That being said it's a bit curious because a lot of other distributions have upgraded to 1.7. Do we have a minimal reproduction scenario?
