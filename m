From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Tue, 22 Oct 2024 18:59:17 +0000
Message-ID: <350201.c2430023828@nixpkgs.nixlore.dev>
In-Reply-To: <350201@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#issuecomment-2430023828
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somthing I noticed:
```shell
$ results/clang-uml-x86_64-linux/bin/clang-uml --version
> clang-uml 0.0.0-unknown
```
and found out one can maybe fix it with `GIT_VERSION`:
https://github.com/bkryza/clang-uml/issues/211

But it can be done in a later PR, ideally in combination with `versionCheckHook` and `testers.testVersion` ;)
