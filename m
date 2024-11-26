From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix build for musl
Date: Tue, 26 Nov 2024 19:40:19 +0000
Message-ID: <359372.c2501777178@nixpkgs.nixlore.dev>
In-Reply-To: <359372@nixpkgs.nixlore.dev>
References: <359372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359372#issuecomment-2501777178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should add a comment that these are not just for Musl? (Not that we should be deleting Musl patches necessarily either. And I guess these will probably make their way upstream anyway?)

(They're being fetched from upstream's mailing list, but seem to have been missed.  I've just bumped both of them.)

> Edit: Oh, I guess what you’re saying is that the implicit function declarations are only present when using Musl?

Yes.
