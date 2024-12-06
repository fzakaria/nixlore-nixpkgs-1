From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Fri, 06 Dec 2024 23:50:50 +0000
Message-ID: <362412.r2486162800@nixpkgs.nixlore.dev>
In-Reply-To: <362412@nixpkgs.nixlore.dev>
References: <362412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362412#pullrequestreview-2486162800
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia_19-bin` and `julia_110-bin` are both failing for me with the BLAS test we talked about before. Maybe we should disable this test?

I'm running the package tests now for `julia_111-bin` but they look fine so far. Thanks for figuring this out!
