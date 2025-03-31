From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Mon, 31 Mar 2025 18:35:51 +0000
Message-ID: <394957.c2767082133@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2767082133
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 5 packages failed to build:
> * nixStatic

Test failure in `pkgsStatic.git`

```
       > Test Summary Report
       > -------------------
       > t2082-parallel-checkout-attributes.sh            (Wstat: 256 (exited 1) Tests: 5 Failed: 1)
       >   Failed test:  2
       >   Non-zero exit status: 1
```

> * zon2nix

Failure in `zig`

```
error: lld-link: relocation against symbol in discarded section: __extendhfsf2
```

(and many more lines like that)
