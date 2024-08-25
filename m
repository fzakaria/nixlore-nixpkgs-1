From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 1.5.43.2 -> 1.5.44.1
Date: Sun, 25 Aug 2024 02:05:16 +0000
Message-ID: <337099.c2308621198@nixpkgs.nixlore.dev>
In-Reply-To: <337099@nixpkgs.nixlore.dev>
References: <337099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337099#issuecomment-2308621198
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a test failing intermittently due to a race condition accessing a socket. Failed more often on Darwin. Went ahead and disabled it.
