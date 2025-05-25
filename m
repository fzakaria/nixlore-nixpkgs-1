From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852au: fix build
Date: Sun, 25 May 2025 10:31:04 +0000
Message-ID: <410672.c2907743956@nixpkgs.nixlore.dev>
In-Reply-To: <410672@nixpkgs.nixlore.dev>
References: <410672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410672#issuecomment-2907743956
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the patch, it is good, but maybe it should be sent as a PR for the upstream repo.

The patch actually came [from the upstream repo](https://github.com/lwfinger/rtl8852au/pull/115), it was just vendored because the PR is still open and therefore the patch might change. Do you think I should add a comment as a reference or is it fine like this?

> The problem is that, sadly, Larry W. Finger (the developer/maintainer for these drivers) passed away last year, and as far as I know no one has stepped up to replace him.

Yeah, I've seen someone mention this, upstream. Hope he rests in peace.
