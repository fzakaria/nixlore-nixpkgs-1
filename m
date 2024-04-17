From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `npm`/`yarn` hooks not depend on `nix`
Date: Wed, 17 Apr 2024 13:52:55 +0000
Message-ID: <304779.c2061319175@nixpkgs.nixlore.dev>
In-Reply-To: <304779@nixpkgs.nixlore.dev>
References: <304779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304779#issuecomment-2061319175
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed by #281902

Oh, wow, I totally missed that PR. I guess, great minds think alike)))

Although it seems that it only touches `prefetch-yarn-deps`, so a similar PR for `prefetch-npm-deps` would also be required.
