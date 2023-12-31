From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 31 Dec 2023 20:32:16 +0000
Message-ID: <269551.c1873033463@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1873033463
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For $reasons I'm setting this stuff up in activation scripts on work machines, and trying to fit that back into derivations is going to be messy. Frankly I just don't have the time or motivation for these kinds of changes at the moment, so I'm reverting my nixpkgs for now.

For what it's worth, disabling this via `disabledModules` also doesn't work easily, because options related to the `ldso` module are used outside of it.

I understand the motivation behind this and it's of course a good idea to make an easy declarative setup available for simple use-cases, but - as is my usual criticism - things like this should always provide an escape hatch.
