From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 00:03:54 +0000
Message-ID: <354526.c2465920088@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2465920088
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, the "proper" fix would be to merge #345260, right?

Sort of, yes.
But this won't land in 24.11, so umless we merge this thing first, we'll ship a partly broken package on 24.11.
