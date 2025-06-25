From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: drop
Date: Wed, 25 Jun 2025 22:39:04 +0000
Message-ID: <419916.c3006442592@nixpkgs.nixlore.dev>
In-Reply-To: <419916@nixpkgs.nixlore.dev>
References: <419916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419916#issuecomment-3006442592
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vieb is an electron browser which are unsafe be design due to lack of proper sandboxing.

This completely goes against my understanding of the project. To the best of my understanding, Electron does in fact provide sandboxing mechanisms, which vieb is indeed using.

> Also, it has no commiter among its maintainers, which [is required](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package).

Are you referring to this?

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

It's debatable whether that applies here, as (according to my above understanding) the security is almost entirely a function of electron itself, which this package follows any updates of automatically.
