From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: init at 2.0.21
Date: Wed, 12 Jun 2024 07:42:20 +0000
Message-ID: <319134.c2162326348@nixpkgs.nixlore.dev>
In-Reply-To: <319134@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134#issuecomment-2162326348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would differ from the other nodePackages, is that fine?

We don't want any new nodePackages as they are a pain to update and maintain.

> This effectively updates all nodePackages, resulting in broken packages that depend on those. How do we deal with something like that in nixpkgs?

We don't, nodePackages is broken by design and if you care enough about a package in it, that it being broken is a problem, it should be packaged separately.

> This package should replace @volar/vue-language-server. How do we deal with deprecations in nixpkgs? Should I remove @volar/vue-language-server in another PR?

Yes, same PR. See the readme in nodePackages and aliases file for node.
