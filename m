From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-08-27 -> 0-unstable-2025-01-13, fix cross
Date: Wed, 15 Jan 2025 06:52:09 +0000
Message-ID: <373848.r2551686519@nixpkgs.nixlore.dev>
In-Reply-To: <373848@nixpkgs.nixlore.dev>
References: <373848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373848#pullrequestreview-2551686519
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be building fine, but the executable doesn't work. I think we need to wrap it with the library as well:

```
./result/bin/naja_edit: error while loading shared libraries: libnaja_bne.so: cannot open shared object file: No such file or directory
```
