From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Wed, 28 Feb 2024 23:31:08 +0000
Message-ID: <290979.c1970091040@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1970091040
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just checking in; would you be fine with me adapting this PR to include those two attributes?

1. I'd support documenting "a way" of making applications that hard-code these paths (like ollama) "just work", thereby also acknowledging that it's a pattern of abuse that exists.
2. I haven't considered whether a boolean flag like `mount-usr-local` is the best way to go, but is "a way".
3. For example, however, if we moved your `mounts` from `let ... in` into `options`, these boolean flags become kind of "redundant"

Sorry, I'm not thinking clearly today and I'm not very responsive this week. What do you think about the above points?
