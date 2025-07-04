From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Fri, 04 Jul 2025 16:55:00 +0000
Message-ID: <422069.c3036879146@nixpkgs.nixlore.dev>
In-Reply-To: <422069@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#issuecomment-3036879146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting label combos:
- Solo maintainers changing their own package: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen%20is%3Apr%20label%3A%229.needs%3A%20reviewer%22%20label%3A%2211.by%3A%20package-maintainer%22
- First time contributors who don't know whom to ask: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen%20is%3Apr%20label%3A%229.needs%3A%20reviewer%22%20label%3A%2212.first-time%20contribution%22%20
