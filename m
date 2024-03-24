From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: patch ttfdump buffer overflow, CVE 2024-25262
Date: Sun, 24 Mar 2024 23:06:59 +0000
Message-ID: <298721.c2016980325@nixpkgs.nixlore.dev>
In-Reply-To: <298721@nixpkgs.nixlore.dev>
References: <298721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298721#issuecomment-2016980325
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a few packages (eg. python3.11-biopython-1.83) seem to fail to build after this, unsure if they were already failing before.

Most likely already broken, that's quite usual with python packages.

> also, shouldn't this be backported?

Probably yes! I think the ttfdump sources haven't changed in ages. If the patch applies cleanly, we should be good.
