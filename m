From: "calops" <calops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Mon, 23 Dec 2024 11:14:50 +0000
Message-ID: <366645.c2559485150@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2559485150
X-GitHub-Login: calops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if we could change the default version to 1.18 later and first land 1.18 without requiring any breakage.

I agree on principle, no reason to tie the two together if we can release 1.18 right away.

> As far as I understand this is blocked by several packages that would break because of 1.18…

Would we have to fix these packages by moving them to the previous default version of elixir, or is the correct behavior to let them break and notify the maintainers to choose the best strategy (either fix upstream, patch the package or use the old elixir version)?
