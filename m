From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ollama` fails to launch CUDA runner with `libcublas.so` not found
Date: Tue, 17 Sep 2024 16:08:59 +0000
Message-ID: <342385.c2356355749@nixpkgs.nixlore.dev>
In-Reply-To: <342385@nixpkgs.nixlore.dev>
References: <342385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342385#issuecomment-2356355749
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if my change could be resolved by putting in LD_LIBRARY_PATH. I'll try and do some testing in the next couple days
