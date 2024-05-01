From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: set build_number/build_commit for version info
Date: Wed, 01 May 2024 00:16:50 +0000
Message-ID: <305890.r2032845313@nixpkgs.nixlore.dev>
In-Reply-To: <305890@nixpkgs.nixlore.dev>
References: <305890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305890#pullrequestreview-2032845313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 305890` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- llama-cpp
- local-ai
- tabby
```
$ results/llama-cpp/bin/llama --version
version: 2746 (e2764cd)
built with gcc (GCC) 13.2.0 for x86_64-unknown-linux-gnu
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
