From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 11:01:09 +0000
Message-ID: <290979.c1962328374@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1962328374
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you were faster:)

> But honestly, I think this is a very common practice I fear.

What I'm thinking is, and this concerns the `/usr/bin` and `/usr/lib` paths from the original PR, we could add options like `cdi.dynamic.nvidia.mount-usr-local`, `mount-usr-bin`, etc. I'd set them to `false` by default

> we don't lose much in the process.

Fairly hard to say. This increases pollution/complexity of the environment, i.e. makes errors and successes less deterministic
