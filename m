From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 25 Jun 2025 15:08:22 +0000
Message-ID: <419026.c3005142285@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3005142285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like on aarch64-linux, rider & clion need `libxml2.so.2`

On aarch64-darwin, the failure was a local failure (No space left on device) caused by trying to build too much stuff in a github actions runner, so it is possible the build would've succeeded if there was more disk space.
