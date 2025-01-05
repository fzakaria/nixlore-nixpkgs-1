From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: 1.12.1 -> 2.3.0
Date: Sun, 05 Jan 2025 08:43:06 +0000
Message-ID: <343086.c2571548825@nixpkgs.nixlore.dev>
In-Reply-To: <343086@nixpkgs.nixlore.dev>
References: <343086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343086#issuecomment-2571548825
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gerbera-1.12.1 on master is broken (fails to compile) since the upgrade from GCC 13 to GCC 14, but gerbera-2.3.0 (this PR) compiles fine with GCC 14.
