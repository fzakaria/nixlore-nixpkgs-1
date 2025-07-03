From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{e,f,g,h}*: migrate to format = "pyproject"
Date: Thu, 03 Jul 2025 12:31:58 +0000
Message-ID: <422062.r2982987206@nixpkgs.nixlore.dev>
In-Reply-To: <422062@nixpkgs.nixlore.dev>
References: <422062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422062#pullrequestreview-2982987206
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Those additional relaxed dependencies here (and I think in the first PR as well) look like you fixed some existing build failures. If that's the case, then maybe those fixes should be split out in (a) separate commit(s)?

Not a blocker for me, though.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
