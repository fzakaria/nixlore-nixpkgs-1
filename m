From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Mon, 07 Oct 2024 05:19:34 +0000
Message-ID: <333467.c2395932712@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2395932712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need fixes for the Darwin issues reported [last time](https://github.com/NixOS/nixpkgs/pull/309805); applying https://github.com/util-linux/util-linux/pull/3013 and potentially adding `memorymappingHook` for the `fmemopen` issue should do it.

(Happy to help with this & testing builds if needs be.)
