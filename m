From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysrt: drop nose dependency
Date: Sat, 27 Jul 2024 18:29:45 +0000
Message-ID: <330441.c2254221927@nixpkgs.nixlore.dev>
In-Reply-To: <330441@nixpkgs.nixlore.dev>
References: <330441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330441#issuecomment-2254221927
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please migrate to `pyproject = true;`, and it looks like the licence should be `gpl3Only`. LGTM otherwise.
