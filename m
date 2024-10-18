From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eval-config: Deprecate NIXOS_EXTRA_MODULE_PATH
Date: Fri, 18 Oct 2024 15:07:49 +0000
Message-ID: <349549.c2422693053@nixpkgs.nixlore.dev>
In-Reply-To: <349549@nixpkgs.nixlore.dev>
References: <349549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349549#issuecomment-2422693053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially wrongly claimed this variable wasn't documented; that's `extraModules` that's not documented.

I still need to evaluate what to do with that. It's not as easy to remove, so maybe we shouldn't. Instead unify with `extraBaseModules` in the test framework, and document it? Something for later.
