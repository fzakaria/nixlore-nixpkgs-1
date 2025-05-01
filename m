From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu_xen: unbreak, add missing deps
Date: Thu, 01 May 2025 23:05:24 +0000
Message-ID: <403483.c2845959932@nixpkgs.nixlore.dev>
In-Reply-To: <403483@nixpkgs.nixlore.dev>
References: <403483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403483#issuecomment-2845959932
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub confuses and frightens me sometimes. Sorry for the accidental deletion; here's the original comment:

> I've attempted this through an alternative means here: #403479.

I also wanted to add in a review comment the following:

> I'd hate for `qemu_xen` to be the only one with fixes regarding `libepoxy`, especially since Xen doesn't care about X11 or GL at all!
> 
> If propagating the inputs isn't the way to go, then I'd rather have `qemu_xen` built with `minimal = true`, but I'm unsure if we'd be leaving something out that Xen depends on.
