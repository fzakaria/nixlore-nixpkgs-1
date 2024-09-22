From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 21:01:59 +0000
Message-ID: <343796.c2366963853@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796#issuecomment-2366963853
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's okay :)

The main improvement I see with this API, is that the end user can reach for an entry and edit it through the module system, if they encounter an error or unexpected/opinionated setup. Of course with a recommendation that they report an issue to nixpkgs, but without needing to mess around with `disabledModules` or whatnot in the meanwhile. The new API might be a bit more noisy, but I think that trade is worth it.
