From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Mon, 07 Jul 2025 20:04:33 +0000
Message-ID: <420393.c3046379495@nixpkgs.nixlore.dev>
In-Reply-To: <420393@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#issuecomment-3046379495
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you fetch the additionnal files from your PR instead of vendrong them?

Done. Hopefully using commits can survive future changes to the PR. (The upstream package is published using nonstandard tools and I had to reverse-engineer `__init__.py` with a couple of changes. I don't know if that will need rework to be accepted; I'm hoping to persuade the maintainer to use standard python packaging tools from here out.)
