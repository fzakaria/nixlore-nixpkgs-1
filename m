From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Sat, 22 Mar 2025 04:29:29 +0000
Message-ID: <391734.c2744975987@nixpkgs.nixlore.dev>
In-Reply-To: <391734@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#issuecomment-2744975987
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When https://github.com/abetlen/llama-cpp-python/issues/1979 is fixed, we may be able to remove the fake version setting and rely on the version file included in the package tarball.
