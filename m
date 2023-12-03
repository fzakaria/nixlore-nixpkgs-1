From: "7omb" <7omb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llama-cpp-python: init at 0.2.18
Date: Sun, 03 Dec 2023 05:02:47 +0000
Message-ID: <268712.c1837370358@nixpkgs.nixlore.dev>
In-Reply-To: <268712@nixpkgs.nixlore.dev>
References: <268712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268712#issuecomment-1837370358
X-GitHub-Login: 7omb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found this PR when I was about to [create one](https://github.com/NixOS/nixpkgs/commit/daf66ce0dd7c4c1963f257d1b3b0b3de7522bb28). Because they differ in some aspects, I still want to mention it here to facilitate discussion.

This PR uses the existing llama-cpp package which has the advantage that cuda, rocm etc. should work. The (current) drawback is that it does not use the [vendored llama.cpp version](https://github.com/abetlen/llama-cpp-python/tree/f3b844ed0a139fc5799d6e515e9d1d063c311f97/vendor) and requires patches.
