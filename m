From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Wed, 04 Dec 2024 08:17:17 +0000
Message-ID: <328280.r2477624273@nixpkgs.nixlore.dev>
In-Reply-To: <328280@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#pullrequestreview-2477624273
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Though the package currently fails to build anyway.
```
In file included from elfexport.cpp:98:
/nix/store/igpj0whp9b8kjcq37zpn4hax1nxspbq4-glibc-2.40-36-dev/include/asm/elf.h:14:15: error: expected constructor, destructor, or type conversion before '(' token
   14 | _Static_assert(sizeof(struct x86_xfeat_component) % 4 == 0, "x86_xfeat_component is not aligned");
      |               ^
make[2]: *** [Makefile:766: elfexport.lo] Error 1
```

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
