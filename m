From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.1; fix build
Date: Wed, 08 Nov 2023 21:04:46 +0000
Message-ID: <266252.c1802671832@nixpkgs.nixlore.dev>
In-Reply-To: <266252@nixpkgs.nixlore.dev>
References: <266252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266252#issuecomment-1802671832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

succeeds if the binary component is built [setup.py](https://github.com/amazon-ion/ion-python/blob/c8f80488705bffa6f042a1d383598d42343fa3b0/setup.py#L23) but that pulls more stuff down via git. seems like a mess to me -- not sure how it was not broken previously. perhaps something having to do with the sub-modules changing -- not particularly sure how git submodules are setup but would assume they are pegged to a revision via the parent.
