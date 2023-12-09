From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.23 -> 0.2.24
Date: Sat, 09 Dec 2023 20:30:11 +0000
Message-ID: <270504.c1848673919@nixpkgs.nixlore.dev>
In-Reply-To: <270504@nixpkgs.nixlore.dev>
References: <270504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270504#issuecomment-1848673919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can't actually be fixed because they complain about `typeguard` being too recent.
Indeed, the `jaxtyping` dev mention that it is not working fine with `typeguard>2`.
I disabled the tests, but we should merge this update anyway as this "problem" is brought by this update.
