From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] icu: 73.2 -> 74.1
Date: Wed, 24 Jan 2024 21:22:00 +0000
Message-ID: <264932.c1908937846@nixpkgs.nixlore.dev>
In-Reply-To: <264932@nixpkgs.nixlore.dev>
References: <264932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264932#issuecomment-1908937846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, should've been clearer, you indeed wouldn't use `pkgs/by-name` with `nixVersions.*` or `icuVersions.*`. It's not something that can be done with `pkgs/by-name` yet.
