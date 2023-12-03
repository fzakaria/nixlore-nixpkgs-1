From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.csound-expression-typed: unbreak
Date: Sun, 03 Dec 2023 10:34:32 +0000
Message-ID: <271229.c1837437969@nixpkgs.nixlore.dev>
In-Reply-To: <271229@nixpkgs.nixlore.dev>
References: <271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271229#issuecomment-1837437969
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the `csound-*` packages are all broken because of a dependency on `csound-expression-dynamic`, which is marked as broken in `broken.yaml`. You would need to fix that package before the other ones can be unbroken.

(Also, it would be better if you could fix everything in a single PR, so as not to scatter the discussion.)
