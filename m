From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: fix darwin
Date: Thu, 09 Jan 2025 13:50:01 +0000
Message-ID: <371275.c2580231206@nixpkgs.nixlore.dev>
In-Reply-To: <371275@nixpkgs.nixlore.dev>
References: <371275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371275#issuecomment-2580231206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test/api/run.sh: API testing results: 13 ok, 1 failed
make[2]: *** [makefile:3: api] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-cadical-2.1.2.drv-0/source/test'
make[1]: *** [makefile:101: test] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-cadical-2.1.2.drv-0/source/build'
make: *** [makefile:17: test] Error 2
```
