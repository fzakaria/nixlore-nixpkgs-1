From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpx-animator: init at 1.8.2
Date: Tue, 03 Jun 2025 05:49:47 +0000
Message-ID: <409600.c2933571361@nixpkgs.nixlore.dev>
In-Reply-To: <409600@nixpkgs.nixlore.dev>
References: <409600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409600#issuecomment-2933571361
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @normalcea, learning a lot here (eg about `stdenvNoCC`). I've applied your patches and split apart the commit adding myself as a maintainer.

My only question is why are you adding `gradle` as an attr on the derivation? I know it will let someone override it with `overrideAttrs` -- is that the only reason?
