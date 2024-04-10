From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/guix: add authorizedKeys option
Date: Wed, 10 Apr 2024 04:27:57 +0000
Message-ID: <303005.c2046517748@nixpkgs.nixlore.dev>
In-Reply-To: <303005@nixpkgs.nixlore.dev>
References: <303005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303005#issuecomment-2046517748
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `substituters` option from https://github.com/NixOS/nixpkgs/pull/294686, won’t this break `guix archive --authorize` without a reasonable replacement? Of course you can always clobber the symlink with your own file, but that doesn’t seem very usable for people who want to add their own authorized substituters
