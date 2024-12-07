From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Sat, 07 Dec 2024 16:44:16 +0000
Message-ID: <362412.c2525241056@nixpkgs.nixlore.dev>
In-Reply-To: <362412@nixpkgs.nixlore.dev>
References: <362412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362412#issuecomment-2525241056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `julia_19-bin` and `julia_110-bin` are both failing for me with the BLAS test we talked about before. Maybe we should disable this test?

I think we shouldn't. Since it's really failing failing, it would give out wrong computations on failing platforms, which is detrimental if you rely on it to be correct.
