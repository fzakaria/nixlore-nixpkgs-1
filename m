From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 5.9.14 -> 6.0.2
Date: Sun, 12 Jan 2025 18:56:33 +0000
Message-ID: <362302.c2585879204@nixpkgs.nixlore.dev>
In-Reply-To: <362302@nixpkgs.nixlore.dev>
References: <362302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362302#issuecomment-2585879204
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I haven't really tried Strongswan 6 (yet) myself, which is partially why I wanted to improve the tests covering it (#370840). The code LGTM, I'd just like to be able to run the tests for all versions of the package (if we end up with more than one).

As for whether to drop 5.9: I don't know the lifecycle of strongswan. Is 5.9 EOL soon? Or is 5.9 supported long-term side by side with 6.0? In the former case, I would just go "strongswan: 5.9 -> 6.0". In the latter case, we might do nixpkgs a favor of keeping both versions around.

I promise to read up on the release cycle later, unless someone beats me to it here.
