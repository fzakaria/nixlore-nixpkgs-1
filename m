From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.mdb: init as mdbtools alias
Date: Fri, 02 May 2025 05:57:30 +0000
Message-ID: <347347.c2846430493@nixpkgs.nixlore.dev>
In-Reply-To: <347347@nixpkgs.nixlore.dev>
References: <347347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347347#issuecomment-2846430493
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff lgtm. one suggestion I can make wrt nix code is to adopt finalAttrs syntax instead of `rec` for stdenv.mkDerivation.

but I know nothing about mdbtools or odbc to test it properly.
