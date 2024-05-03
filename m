From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ncurses5
Date: Fri, 03 May 2024 20:42:28 +0000
Message-ID: <308784.c2093735106@nixpkgs.nixlore.dev>
In-Reply-To: <308784@nixpkgs.nixlore.dev>
References: <308784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308784#issuecomment-2093735106
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You haven't had a succeeding build yet, so `--rebuild` doesn't work. You just run normal build again to retry.

in the issue they say `nix build nixpkgs#pkgsi686Linux.ncurses5` (without `--rebuild`) fails with the same error
