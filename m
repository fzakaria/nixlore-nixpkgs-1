From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 20:24:17 +0000
Message-ID: <421201.c3020578384@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3020578384
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the risk is with the depending package if they're going to use `overrideAttrs`.

Yes, that's what I like about `overrideAttrs`. It shouldn't be up to the maintainer of package A to make sure the overridden version of it that package B uses still works.
