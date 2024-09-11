From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: use patched editline
Date: Wed, 11 Sep 2024 16:33:23 +0000
Message-ID: <341131.c2344136206@nixpkgs.nixlore.dev>
In-Reply-To: <341131@nixpkgs.nixlore.dev>
References: <341131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341131#issuecomment-2344136206
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Sure, that makes sense. In my view the risk is relatively low because (as @lf- said) Lix does not _need_ this patch -- if it fails to apply in the future, we can remove it with only a minor UX regression. And I think it makes sense to ship it to match upstream. But I'm fine waiting to see how the `editline` PR goes.
