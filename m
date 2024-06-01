From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: use nose to run tests
Date: Sat, 01 Jun 2024 20:55:39 +0000
Message-ID: <316465.c2143586962@nixpkgs.nixlore.dev>
In-Reply-To: <316465@nixpkgs.nixlore.dev>
References: <316465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316465#issuecomment-2143586962
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started writing a long message speculating about why OfBorg didn't catch this, and then I realized: it's because this derivation has the unfree `tarsnap` as an input, so Hydra won't build this at all.
