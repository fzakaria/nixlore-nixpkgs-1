From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Mon, 01 Jul 2024 12:09:35 +0000
Message-ID: <313554.c2199977550@nixpkgs.nixlore.dev>
In-Reply-To: <313554@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#issuecomment-2199977550
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-fast-build has recently received its 1.0.0 release, this probably could be updated to use the release tag instead of HEAD.

Also, minor nit but I think `with lib;` is actively discouraged in the meta field.
