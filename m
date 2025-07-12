From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerfile-language-server: 0.11.0 -> 0.14.1
Date: Sat, 12 Jul 2025 16:09:01 +0000
Message-ID: <398208.r3013336831@nixpkgs.nixlore.dev>
In-Reply-To: <398208@nixpkgs.nixlore.dev>
References: <398208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398208#pullrequestreview-3013336831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good so far.

Please remove `dockerfile-language-server-nodejs`, though. And then add an alias in `pkgs/top-level/aliases.nix` to point from `dockerfile-language-server-nodejs` to `dockerfile-language-server`. We don't need to keep the old thing around.
