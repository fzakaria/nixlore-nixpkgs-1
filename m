From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.sphinx: drop sphinxcontrib-apidoc
Date: Mon, 12 Feb 2024 20:13:47 +0000
Message-ID: <288364.c1939494598@nixpkgs.nixlore.dev>
In-Reply-To: <288364@nixpkgs.nixlore.dev>
References: <288364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288364#issuecomment-1939494598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we specify `passthru.optional-dependencies` like normal?

Because it is no optional dependency. The plugin loading mechanism was broken before and adding sphinxcontrib-apidoc to sphinx was only a hack.
