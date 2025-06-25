From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 2.3.6 -> 2.3.7
Date: Wed, 25 Jun 2025 10:21:09 +0000
Message-ID: <419511.c3004236691@nixpkgs.nixlore.dev>
In-Reply-To: <419511@nixpkgs.nixlore.dev>
References: <419511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419511#issuecomment-3004236691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vimPlugins have `meta.hydraPlatforms = [ ]`. This means they are technically no "rebuilds" and thus are not eval'ed in CI.
