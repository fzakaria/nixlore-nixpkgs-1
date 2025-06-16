From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 22:35:33 +0000
Message-ID: <359191.c2978371231@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2978371231
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That example is verbose and a maintenance burden. I think it makes more sense with a magic `__dontClobberPosition` to let the `meta.position` go through, or even allow using `lib.mkForce`
