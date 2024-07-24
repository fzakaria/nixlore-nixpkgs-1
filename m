From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lspce: make users be able to override it
Date: Wed, 24 Jul 2024 18:33:45 +0000
Message-ID: <329709.c2248665053@nixpkgs.nixlore.dev>
In-Reply-To: <329709@nixpkgs.nixlore.dev>
References: <329709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329709#issuecomment-2248665053
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it looks like a convoluted version of what I did before, namely, promoting lspce-module to a top-level package.

Further, given what happened at https://github.com/NixOS/nixpkgs/pull/324199 and https://github.com/NixOS/nixpkgs/pull/325517, it is better to top-level it.

(TL;DR - the parameter was overridden by a custom overlay.)
