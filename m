From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 02 Jul 2024 19:56:13 +0000
Message-ID: <323869.r2154737486@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#pullrequestreview-2154737486
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think passing to an _unwrapped_ compiler is going to work very well, because it won't be able to find requisite headers.

Fair enough.  I guess even with BPF, you could have header-only libraries you'd want to use, and it's only a warning.

Maybe as we get more experience with this it'll become clearer what a good solution will be…
