From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.9.0 -> 4.9.1
Date: Thu, 12 Sep 2024 03:10:19 +0000
Message-ID: <331445.c2345179396@nixpkgs.nixlore.dev>
In-Reply-To: <331445@nixpkgs.nixlore.dev>
References: <331445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2345179396
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, building `lean4` on `x86_64-darwin` still seems to time-out even after adding `timeout = 24 * 3600;` in [this commit](https://github.com/NixOS/nixpkgs/commit/9549b2df283ad675e42e4f3db1a29d2dc4d1130b) (see [this from OfBorg](https://github.com/NixOS/nixpkgs/pull/331445/checks?check_run_id=29949634100)).
@kurnevsky any suggestions?
