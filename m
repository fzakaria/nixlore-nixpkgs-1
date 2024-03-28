From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gevent: avoid use of vendored libraries
Date: Thu, 28 Mar 2024 07:32:24 +0000
Message-ID: <299503.c2024578895@nixpkgs.nixlore.dev>
In-Reply-To: <299503@nixpkgs.nixlore.dev>
References: <299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299503#issuecomment-2024578895
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, that didn't go exactly as planned. At least I didn't trigger the CODEOWNERS bug :D

Anyway, I was confused as to why this is a mass-rebuild, but sphinx depends on gevent indirectly and I guess that's used for building a _lot_ of docs ^^
