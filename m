From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sh hx` fails
Date: Mon, 15 Apr 2024 11:01:25 +0000
Message-ID: <304186.c2056555015@nixpkgs.nixlore.dev>
In-Reply-To: <304186@nixpkgs.nixlore.dev>
References: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186#issuecomment-2056555015
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, i guess i mixed something up. Running `kitty sh -c hx` and `kitty bash -c hx` both work.

I still wonder why `kitty sh hx` used to work but doesn't anymore as e.g. `kitty sh aerc` still works.

I'm happy to close this if this irrelevant and i'm just using the commands the wrong way.
