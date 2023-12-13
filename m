From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Wed, 13 Dec 2023 11:29:28 +0000
Message-ID: <273876.c1853745332@nixpkgs.nixlore.dev>
In-Reply-To: <273876@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#issuecomment-1853745332
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any specific reason to use this version and not https://docs.nvidia.com/datacenter/tesla/tesla-release-notes-535-129-03/index.html ?
> 
> Yes, I'm planning to create another PR with CUDA 12.2.2: https://github.com/timothyklim/nixpkgs/commit/444fd6f94aeca98e8b54eaff49b75f0fd81c4795 where both versions the same or I miss something?

The cuda version support is the same on both drivers, but the one I linked is a more recent release.
