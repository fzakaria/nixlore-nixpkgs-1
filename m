From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimports from gotools seems to depend on go at runtime in some cases.
Date: Thu, 20 Mar 2025 07:00:44 +0000
Message-ID: <390770.c2739396045@nixpkgs.nixlore.dev>
In-Reply-To: <390770@nixpkgs.nixlore.dev>
References: <390770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390770#issuecomment-2739396045
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @SuperSandro2000 knows more about it. I think it possible to override the runtime go package in this derivation if we need something else.
