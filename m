From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Mon, 10 Feb 2025 21:50:25 +0000
Message-ID: <380725.c2649321288@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2649321288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`safestrings` still fails with:
```
/tmp/nix-build-safestringlib-1.2.0-unstable-2024-10-21.drv-1/source/unittests/test_memset_s.c:30:35: error: too few arguments to function call, expected 4, have 3
   30 |     rc = memset_s(NULL, LEN, value);
      |          ~~~~~~~~
```
