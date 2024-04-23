From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tarball job optimizations
Date: Tue, 23 Apr 2024 06:57:14 +0000
Message-ID: <306095.c2071568249@nixpkgs.nixlore.dev>
In-Reply-To: <306095@nixpkgs.nixlore.dev>
References: <306095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306095#issuecomment-2071568249
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They kind of are, but we have `all-attrs-eval-under-tryEval` now which mostly checks the same thing and is, uh, about 100x faster?
