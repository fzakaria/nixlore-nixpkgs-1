From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Mon, 20 Nov 2023 16:29:25 +0000
Message-ID: <266362.c1819403195@nixpkgs.nixlore.dev>
In-Reply-To: <266362@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#issuecomment-1819403195
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough! I guess with `hasExt`, you can even do

```nix
lib.fileset.fileFilter (file:
  lib.any file.hasExt [ "hs" "nix" ]
) ./.
```

which is pretty short
