From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen support might require some patches from QubesOS for better workstation compatibility.
Date: Sun, 08 Sep 2024 19:43:55 +0000
Message-ID: <340544.c2336801937@nixpkgs.nixlore.dev>
In-Reply-To: <340544@nixpkgs.nixlore.dev>
References: <340544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340544#issuecomment-2336801937
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not make major changes to the Xen source. Would it be agreeable to package `qubes-vmm-xen` and `qubes-linux-kernel` as separate packages instead?
