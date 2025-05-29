From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Thu, 29 May 2025 15:34:08 +0000
Message-ID: <400941.c2919775212@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-2919775212
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, I have been successfully using that on Linux & Darwin x86_64.

I have one ask: can we add bash onto `PATH` for bazel? (see `defaultShellUtils`).

This will allow the sh rules to work, which I believe is a sensible thing to do, and I had to do it to use [cerisier/toolchains_llvm_bootstrapped].

Thanks for the work!

[cerisier/toolchains_llvm_bootstrapped]: https://github.com/cerisier/toolchains_llvm_bootstrapped
