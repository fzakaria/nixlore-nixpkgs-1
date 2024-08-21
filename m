From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.pam: remove `with lib;`
Date: Wed, 21 Aug 2024 22:22:28 +0000
Message-ID: <336404.r2252092591@nixpkgs.nixlore.dev>
In-Reply-To: <336404@nixpkgs.nixlore.dev>
References: <336404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336404#pullrequestreview-2252092591
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A nixosTests.pam-file-contents` fails on master, too.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
