From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: ci/eval: evaluate the `tests` attribute of packages and callables
Date: Tue, 10 Jun 2025 12:32:17 +0000
Message-ID: <364339.c2959023290@nixpkgs.nixlore.dev>
In-Reply-To: <364339@nixpkgs.nixlore.dev>
References: <364339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364339#issuecomment-2959023290
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential problem: A lot of those `tests` are linked to `nixosTests` - and evaluating those is quite expensive, right?
