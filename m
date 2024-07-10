From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 21:21:40 +0000
Message-ID: <325181.c2221507329@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2221507329
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems `agda-pkg` is being unmaintained upstream (https://github.com/agda/agda-pkg/issues/49). Since no pkgs inside `nixpkgs` seem to depend on it and this does not appear to be a simple fix, I'll vote to remove this package.  @alexarice you are listed as maintainer of this package: What do you recommend?
