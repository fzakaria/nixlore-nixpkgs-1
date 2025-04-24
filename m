From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: Move nasm to nativeBuildInputs
Date: Thu, 24 Apr 2025 04:55:21 +0000
Message-ID: <401287.c2826383347@nixpkgs.nixlore.dev>
In-Reply-To: <401287@nixpkgs.nixlore.dev>
References: <401287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401287#issuecomment-2826383347
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, awesome catch!
> 
> Since this is advertised as an x86(-64) assembler, is it something we should make optional based on architecture?

That would make sense, done.
