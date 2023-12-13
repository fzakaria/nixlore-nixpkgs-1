From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add `databaseDir` option
Date: Wed, 13 Dec 2023 00:04:11 +0000
Message-ID: <273693.c1853054580@nixpkgs.nixlore.dev>
In-Reply-To: <273693@nixpkgs.nixlore.dev>
References: <273693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273693#issuecomment-1853054580
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dataDir` is certainly a better name for the `-data` argument, but we can't change its current usage without going through a deprecation cycle.
