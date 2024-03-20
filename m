From: "leonschoorl" <leonschoorl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: update src url
Date: Wed, 20 Mar 2024 13:49:30 +0000
Message-ID: <297457.c2009613524@nixpkgs.nixlore.dev>
In-Reply-To: <297457@nixpkgs.nixlore.dev>
References: <297457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297457#issuecomment-2009613524
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a `nix-build -A jdupes` reports the same nix store path, so I believe this shouldn't cause any rebuilds.

And after building once with these changes, I could even revert them again. And because the sources are now cached jdupes still builds successfully.
