From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqalculate: Make it easier to change gnuplot hardcoding
Date: Sun, 01 Jun 2025 07:13:32 +0000
Message-ID: <412773.c2926711533@nixpkgs.nixlore.dev>
In-Reply-To: <412773@nixpkgs.nixlore.dev>
References: <412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412773#issuecomment-2926711533
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of this :)

The PR LGTM, but I'm thinking about whether it might be better to add in a configure option upstream and set it via `configureFlags` instead to reduce future maintenance burden. Have you already considered this?

(Btw: I recently changed my GH username and am FKA alyaeanyx.)
