From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: use `makeBinaryWrapper`
Date: Fri, 22 Mar 2024 01:12:23 +0000
Message-ID: <297790.c2014137482@nixpkgs.nixlore.dev>
In-Reply-To: <297790@nixpkgs.nixlore.dev>
References: <297790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297790#issuecomment-2014137482
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my understanding, is [this bit of nixpkgs docs](https://nixos.org/manual/nixpkgs/unstable/#makewrapper-executable-wrapperfile-args) still accurate, or has the darwin situation changed?

> Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny _compiled_ wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the `execve`-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
