From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-06-19
Date: Fri, 20 Jun 2025 13:24:32 +0000
Message-ID: <418045.c2991637080@nixpkgs.nixlore.dev>
In-Reply-To: <418045@nixpkgs.nixlore.dev>
References: <418045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418045#issuecomment-2991637080
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dunno for the `luarocks-build-X`. seems like I made a mistake in testing rocks-dev-nvim (if you could bo `busted --lua=nlua` as suggested in the linked PR, it should fix the issue)
