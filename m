From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 09:41:11 +0000
Message-ID: <313995.r2098573740@nixpkgs.nixlore.dev>
In-Reply-To: <313995@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#pullrequestreview-2098573740
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package itself LGTM

I don't have experience writing/reading NixOS tests, so I am not able to provide much feedback for that.

---

A final nit would be the ordering of the top attrset:
I'd really recommend putting the python dependencies next to each other and putting `lib` above everything.

---

_In general, this is my personal preference, which you don't have to follow:
`lib`, `stdenv`, the builder-function, fetchers, hooks, build-time deps, normal deps, test deps, other._
_I use this because usually this is the order they appear in the derivation._

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
