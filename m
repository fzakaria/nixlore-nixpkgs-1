From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: allow building on all platforms
Date: Sat, 04 May 2024 16:11:01 +0000
Message-ID: <308994.c2094281113@nixpkgs.nixlore.dev>
In-Reply-To: <308994@nixpkgs.nixlore.dev>
References: <308994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308994#issuecomment-2094281113
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is that true though ? I would prefer to have it fail the build, or mark it as failed automatically.
> 
> Maybe, but the current situation is somewhat bad, like in [#304336 (comment)](https://github.com/NixOS/nixpkgs/pull/304336#discussion_r1575252767) where it spams the log.

Edit: ignore me, that was `auditTmpdir` hook, but the same applies.
