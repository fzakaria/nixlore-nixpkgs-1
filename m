From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rs: fix darwin
Date: Mon, 15 Apr 2024 11:40:41 +0000
Message-ID: <304129.c2056623585@nixpkgs.nixlore.dev>
In-Reply-To: <304129@nixpkgs.nixlore.dev>
References: <304129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304129#issuecomment-2056623585
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you meant to check off that you've built it on aarch64-darwin? I've tested it on x86-_64-linux and it still builds fine there, but maybe it would be better to only run the patch on Darwin rather than ifdefing it in the patch? `patches = lib.optionals stdenv.isDarwin [ ... ];` or so?
