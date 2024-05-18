From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.3 -> 2.40.1
Date: Sat, 18 May 2024 18:05:57 +0000
Message-ID: <309805.c2118904172@nixpkgs.nixlore.dev>
In-Reply-To: <309805@nixpkgs.nixlore.dev>
References: <309805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309805#issuecomment-2118904172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And (aarch64-)darwin build regressed on this update with a different error now: https://hydra.nixos.org/build/260146685
```
libuuid/src/uuid_time.c:89:87: error: aliases are not supported on darwin
```

EDIT: https://github.com/util-linux/util-linux/pull/3013
