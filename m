From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: cargo test is now called with the same environment variables as cargo build
Date: Fri, 11 Oct 2024 08:19:37 +0000
Message-ID: <298108.c2406881705@nixpkgs.nixlore.dev>
In-Reply-To: <298108@nixpkgs.nixlore.dev>
References: <298108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298108#issuecomment-2406881705
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could send upstream a patch to unset that variable in the test. Alternatively we could just skip the test if it's not suitable for our setup.
