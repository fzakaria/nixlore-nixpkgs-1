From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detect-it-easy: 3.09 -> 3.10
Date: Mon, 04 Nov 2024 09:43:58 +0000
Message-ID: <353539.c2454232165@nixpkgs.nixlore.dev>
In-Reply-To: <353539@nixpkgs.nixlore.dev>
References: <353539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353539#issuecomment-2454232165
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got curious. Even though DIE supports aarch64-darwin it actually doesn't build on mac under nix in general because their mac build script doesn't support the Nix package paths. It just tries to force-find qmake under $HOME. --- a mental assumption.
