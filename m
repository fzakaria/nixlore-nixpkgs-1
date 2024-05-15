From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Wed, 15 May 2024 10:33:22 +0000
Message-ID: <308059.c2112152312@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#issuecomment-2112152312
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I tried one more time and it's fine...I'm not sure what I did wrong.

https://github.com/NixOS/nixpkgs/commit/ce1f376cae77ce7b945024d613f911e49f97bc04

I updated the hash. Looks good. Now.

```
~/projects/opensource/nixos-nixpkgs$ ./result/bin/n98-magerun2 --version
n98-magerun2 7.4.0 (commit: @git_commit_short@) by netz98 GmbH
```
