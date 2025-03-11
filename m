From: "mreineck" <mreineck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 17:56:10 +0000
Message-ID: <388941.c2715228985@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#issuecomment-2715228985
X-GitHub-Login: mreineck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it seems that this is not  a `long double` issue ... is it possible by any chance that `ptrdiff_t` is not equivalent to `int64_t` on Darwin?
