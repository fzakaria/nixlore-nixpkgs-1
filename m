From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Wed, 21 May 2025 10:26:00 +0000
Message-ID: <383648.c2897435466@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2897435466
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now switched back to cacache-based dependency handling, as in fetchNpmDeps. This should make different platforms consistent. Could you test the darwin build again, @aduh95?
