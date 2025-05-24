From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granian: Unsupported system page size on aarch64
Date: Sat, 24 May 2025 17:24:19 +0000
Message-ID: <410572.c2906940482@nixpkgs.nixlore.dev>
In-Reply-To: <410572@nixpkgs.nixlore.dev>
References: <410572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410572#issuecomment-2906940482
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I had hoped [#393724](https://github.com/NixOS/nixpkgs/pull/393724) would help against this? Or does granian vendor jemalloc instead of relying on the system lib?

I am not 100% certain, but I think granian (or rather jemallocator library it depends on) compiles its own jemalloc? At least that's what I got from reading https://github.com/tikv/jemallocator/blob/master/README.md
