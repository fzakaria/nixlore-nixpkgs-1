From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Mon, 02 Sep 2024 10:53:10 +0000
Message-ID: <337253.c2324432768@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2324432768
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the first time I've ever seen an offer to co-maintain a package pushed back on in Nixpkgs...

I'm very sorry; this wasn't my intention at all! The original PR used to just add the maintainers to QEMU, but the conditional check to add maintainers was a bit too over-engineered. May we return to the first version of this PR and just add the `meta.maintainers` from Xen as co-maintainers? I was somewhat convinced that all `qemu_xen`-specific bugs would be related to Xen, but your view does make a lot of sense.
