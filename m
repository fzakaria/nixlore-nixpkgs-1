From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sat, 02 Mar 2024 14:16:21 +0000
Message-ID: <289108.c1974807508@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1974807508
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abysssol hey, thank you for this PR !

Actually, I've been working on llama-cpp to include all the shared libs out of the box for ollama.
Potentially, we don't need to fetch-submodule and build llama-cpp, we could just ln -s the output from llama-cpp into the right directory. There might be a bit of a drift in terms of versions, but over the commits, things should largely remain compatible.
Of course since you are a maintainer, it's your decision. I thought it might simplify the process.
