From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: drop unused pcre dependency
Date: Sun, 11 May 2025 10:09:23 +0000
Message-ID: <405971.c2869668551@nixpkgs.nixlore.dev>
In-Reply-To: <405971@nixpkgs.nixlore.dev>
References: <405971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405971#issuecomment-2869668551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Looks like I accidentally added it in 36f9685aeecbd34a8e9f17e0f8bf078eebcc990f. There is indeed no mention of that in https://gitlab.gnome.org/GNOME/evolution-data-server/-/compare/3.28.5...3.30.2, so I think this must have stemmed from the misleading CMake warning (e.g. https://github.com/NixOS/nixpkgs/pull/265463).

Could you please target this to staging-next to reduce the chance of conflicts, since the package was updated there?
