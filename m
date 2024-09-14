From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Sat, 14 Sep 2024 21:17:30 +0000
Message-ID: <341650.c2351158310@nixpkgs.nixlore.dev>
In-Reply-To: <341650@nixpkgs.nixlore.dev>
References: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650#issuecomment-2351158310
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the thought that CUDA libraries are loading in a non-predictable fashion due to the use of dlopen or some source of non-determinism effecting the dynamic linker /lib/ld-linux.so.2?

That's my understanding. Other uses should be explicit in RUNPATH/RPATH.
