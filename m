From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 13:49:50 +0000
Message-ID: <379785.c2639884074@nixpkgs.nixlore.dev>
In-Reply-To: <379785@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#issuecomment-2639884074
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thanks for Linux fix.

Just tried to build on darwin using my remote builder and it fails in configure phase:

```
$ nix-build --argstr system aarch64-darwin -A spatialite_tools

....
       > checking for gcc... clang
       > checking whether the C compiler works... no
       > configure: error: in `/private/tmp/nix-build-spatialite-tools-5.1.0a.drv-0/spatialite-tools-5.1.0a':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
```
