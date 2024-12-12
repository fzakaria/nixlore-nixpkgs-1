From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 12 Dec 2024 03:06:30 +0000
Message-ID: <355973.c2537701956@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2537701956
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One nit: after setting the `tag` attribute I cannot get it from `src` anymore and `src.rev = null`, so it cannot be reused for `meta.changelog` anymore.
