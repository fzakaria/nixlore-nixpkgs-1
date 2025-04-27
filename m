From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.0.17 -> 1.0.23
Date: Sun, 27 Apr 2025 19:16:23 +0000
Message-ID: <402247.c2833601181@nixpkgs.nixlore.dev>
In-Reply-To: <402247@nixpkgs.nixlore.dev>
References: <402247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402247#issuecomment-2833601181
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Goose-cli should be used in PR titles and commit messages. goose is another package

My bad, will fix.

> I feel cargoDeps is unnecessary, no need to do too much for overrideAttrs

I'm not extremely insistent on keeping it in, but I'd ask you to reconsider in this case. I agree we shouldn't have this workaround pasted all over the codebase, but I think it's justifiable with LLM tools because these things move so fast and it's going to be relatively common for users to want to do local overrides rather than waiting for master/unstable. There have been 4 releases since Mar 26.
