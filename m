From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 21:04:38 +0000
Message-ID: <305391.c2067780776@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2067780776
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `autoreconfHook` runs `autoreconf` which will regenerate the `configure` file provided by the curl release tarball.
