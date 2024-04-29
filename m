From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 29 Apr 2024 13:16:19 +0000
Message-ID: <302759.c2082718914@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2082718914
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly where I am pointing at... when will this happen? The update procedure then has a requirement to update chromium also (or vice versa)

Agreed, version mismatch is possible. Anyway this discussion should take place in https://github.com/NixOS/nixpkgs/pull/298944. This pr just switches playwright package from binary download to source build.

browsers.json path is fixed
