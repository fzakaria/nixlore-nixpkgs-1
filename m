From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 20:39:18 +0000
Message-ID: <424177.c3092560398@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#issuecomment-3092560398
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages must not contact the internet outside of FODs; if they do, it’s a bug. So it shouldn’t be worked around, if it is indeed doing DNS lookups for a remote host; the tests should be adjusted or disabled.
