From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.polars` version should be 0.20.0 but hash points to a different version
Date: Wed, 10 Jan 2024 22:37:50 +0000
Message-ID: <280031.c1885854686@nixpkgs.nixlore.dev>
In-Reply-To: <280031@nixpkgs.nixlore.dev>
References: <280031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280031#issuecomment-1885854686
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, I've just had a compilation failure. This is because the maturin used currently is 1.3.0 and polars requires 1.3.2.
the bump is also going to require a maturin bump.
Are you interested in taking care of it ? Otherwise I should be able to make some time at some point.
