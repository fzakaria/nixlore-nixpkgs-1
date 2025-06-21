From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 23.21 -> LTS 23.24
Date: Sat, 21 Jun 2025 11:13:42 +0000
Message-ID: <413046.c2993526652@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046#issuecomment-2993526652
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could just as well drop some minors according to our policy

I would rather do it step by step, but we can definitely remove GHC 8.10 now. Probably best to do with the next h-u PR.
