From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin_0_6: init at 0.6
Date: Sun, 10 Mar 2024 23:47:27 +0000
Message-ID: <293337.r1926731694@nixpkgs.nixlore.dev>
In-Reply-To: <293337@nixpkgs.nixlore.dev>
References: <293337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293337#pullrequestreview-1926731694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> While some newer programs would use the up to date pangolin, some "older" computer vision libraries (like [basalt](https://gitlab.freedesktop.org/mateosss/basalt)) use the 0.6 version, so it would be nice to have this as a separated package for packaging them.

That package is not packaged and since the expression is mostly copied, it would be a better idea to use an override instead when the package gets added. Hence I am closing this.
