From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-wrapper: cannot treat non-ASCII path correctly with locale env `LC_ALL=C`
Date: Wed, 25 Jun 2025 09:40:47 +0000
Message-ID: <419771.c3004118008@nixpkgs.nixlore.dev>
In-Reply-To: <419771@nixpkgs.nixlore.dev>
References: <419771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419771#issuecomment-3004118008
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I'd expect non-ASCII paths to work correctly anywhere with LC_ALL=C.  Why not `LC_ALL=C.UTF-8`?
