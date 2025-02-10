From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Mon, 10 Feb 2025 22:36:02 +0000
Message-ID: <380725.c2649412142@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2649412142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing...
```
/tmp/nix-build-safestringlib-1.2.0-unstable-2024-10-21.drv-1/source/unittests/test_wcscpy_s.c:289:5: error: call to undeclared function 'wmemset_s'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  289 |     wmemset_s(str1, L'x', 20);
      |     ^
```
