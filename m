From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.192 -> 0.193
Date: Mon, 28 Apr 2025 06:17:59 +0000
Message-ID: <402441.c2834090679@nixpkgs.nixlore.dev>
In-Reply-To: <402441@nixpkgs.nixlore.dev>
References: <402441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402441#issuecomment-2834090679
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One new test lacks an rpath/ld_preload to run lcoally:

```
       > ./dwarf_srclang_check: error while loading shared libraries: libelf.so.1: cannot open shared object file: No such file or directory
       > FAIL dwarf_srclang_check (exit status: 127)
```

UPDATE: filed upstream as https://sourceware.org/PR32929
