From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 08:18:37 +0000
Message-ID: <324248.r2176190259@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#pullrequestreview-2176190259
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm left with one fundamental question. What do we gain from limiting the accepted versions? It's an impure wrapper anyway so flexibility seems more important. I could see a use for allowing to constrain the version, as a user, but I don't see why Nixpkgs should constrain this.
