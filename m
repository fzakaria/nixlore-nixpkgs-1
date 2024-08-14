From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: fix compilation with rust 1.80
Date: Wed, 14 Aug 2024 09:28:28 +0000
Message-ID: <334569.c2288282163@nixpkgs.nixlore.dev>
In-Reply-To: <334569@nixpkgs.nixlore.dev>
References: <334569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334569#issuecomment-2288282163
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw, should the package be moved to `pkgs/by-name`?

Up to you, but the more changes are in this PR, the less easy it is to review it quickly, and the motivation here is to prevent an imminent breakage…
