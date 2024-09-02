From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Mon, 02 Sep 2024 07:06:30 +0000
Message-ID: <337253.c2323970982@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2323970982
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason to think that only Xen-specific bugs will be reported against the qemu_xen package.  I'd expect that a lot of the time they might be general QEMU bugs, that happened to manifest for somebody using Xen.

> If there's a `qemu_xen` specific bug, the vendor that fixes it is usually Xen, not QEMU.

I don't think this is a distinction that makes sense to draw.  What does it mean for "QEMU" to be a vendor, if the people regularly developing QEMU (which includes Xen developers) don't count as part of "QEMU"?

Essentially, I'm volunteering to help look after this package as the existing QEMU maintainer, to the extent that I can, which can include updating the package, being a bridge between Nixpkgs users and upstream, etc.  It's normal for packages with multiple maintainers that maintenance work is split between the maintainers, and they focus on different things.  This is the first time I've ever seen an offer to co-maintain a package pushed back on in Nixpkgs...
