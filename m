From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Mon, 30 Jun 2025 01:24:59 +0000
Message-ID: <420469.c3017444733@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3017444733
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to tag @reckenrode in, since this is Darwin adjacent (and I believe I saw these eval failures on Darwin).

What’s the eval error? When I `nix eval --raw -f . pkgsStatic.openssl --system aarch64-darwin` on Darwin on staging from earlier this evening, I don’t get an error.
