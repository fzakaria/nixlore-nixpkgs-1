From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: use upstream naming for cli executable
Date: Tue, 13 Feb 2024 11:22:30 +0000
Message-ID: <287842.c1941274328@nixpkgs.nixlore.dev>
In-Reply-To: <287842@nixpkgs.nixlore.dev>
References: <287842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287842#issuecomment-1941274328
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@techknowlogick I would still like to remove `woodpecker-cli` the executable in the future, so I introduced a deprecation wrapper, rather than a simple link.
