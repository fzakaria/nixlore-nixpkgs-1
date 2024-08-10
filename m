From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygeoip: drop
Date: Sat, 10 Aug 2024 00:53:16 +0000
Message-ID: <330509.c2278915843@nixpkgs.nixlore.dev>
In-Reply-To: <330509@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509#issuecomment-2278915843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking we’d probably want a standard `sopel` installation to include `sopel-help`, since that seems to be the intention of the upstream, but I don’t know how that would be best accomplished (a wrapper package?). In any case it should be handled in another PR, I think.
