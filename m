From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: `testVersion` -> `versionCheckHook` where applicable
Date: Tue, 16 Jul 2024 05:06:18 +0000
Message-ID: <327517.c2230031428@nixpkgs.nixlore.dev>
In-Reply-To: <327517@nixpkgs.nixlore.dev>
References: <327517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2230031428
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're talking about docs, they do say:

> `passthru.tests` have several advantages over running tests during any of the [standard phases](https://github.com/nixos/nixpkgs/blob/master/doc/stdenv/passthru.chapter.md#sec-stdenv-phases):
> * They access the package as consumers would, independently from the environment in which it was built
> * They can be run and debugged without rebuilding the package, which is useful if that takes a long time
> * They don't add overhead to each build

Build overhead is not as relevant but the independent env is relevant and the point I made above.
