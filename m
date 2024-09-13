From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.8.0->1.9.0
Date: Fri, 13 Sep 2024 21:55:52 +0000
Message-ID: <341418.c2350397418@nixpkgs.nixlore.dev>
In-Reply-To: <341418@nixpkgs.nixlore.dev>
References: <341418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341418#issuecomment-2350397418
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a SWIG 4 thing? We may be able to apply whatever upstream patch fixed it to the stable release.

It's more that SWIG 4.2.x, they had to make other changes to their .swig file so it would generate Darwin-buildable code. I tested the faiss nightly yesterday and they're considering cutting a new release (because I asked nicely).

P.S. I tried upstream patches and couldn't make it work.
