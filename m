From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Wed, 06 Mar 2024 17:06:25 +0000
Message-ID: <293817.c1981369589@nixpkgs.nixlore.dev>
In-Reply-To: <293817@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#issuecomment-1981369589
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the upstream mongo does not compile currently. I've tested it with a binary mongodb using the prebuild debian packages but this probably can't  be upstreamed and since the package depends on mongodb this means it can't be tested using current nixpkgs.
