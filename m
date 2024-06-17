From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.3 -> 3.12.4
Date: Mon, 17 Jun 2024 11:57:30 +0000
Message-ID: <317935.c2173192823@nixpkgs.nixlore.dev>
In-Reply-To: <317935@nixpkgs.nixlore.dev>
References: <317935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317935#issuecomment-2173192823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found issues for makefun and twisted, ended up disabling those tests. Creating an issue for mashumaro, since I assume they fixed the issue in one version, then introduced other issues, because they were testing with Python 3.12.3, not 3.12.4.
