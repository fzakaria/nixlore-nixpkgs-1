From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mongodb-6_0: 6.0.19 -> 6.0.23
Date: Thu, 26 Jun 2025 20:29:34 +0000
Message-ID: <412010.c3009898197@nixpkgs.nixlore.dev>
In-Reply-To: <412010@nixpkgs.nixlore.dev>
References: <412010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412010#issuecomment-3009898197
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin for me:

```
       > TypeError: '>' not supported between instances of 'int' and 'NoneType':
       >   File "/private/tmp/nix-build-mongodb-6.0.23.drv-0/source/SConstruct", line 4754:
       >     and env.GetOption('num_jobs') > cpu_count):
       For full logs, run:
```
