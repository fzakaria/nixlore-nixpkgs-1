From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.7.4 -> 3.7.6
Date: Mon, 14 Oct 2024 09:40:35 +0000
Message-ID: <341705.c2410613104@nixpkgs.nixlore.dev>
In-Reply-To: <341705@nixpkgs.nixlore.dev>
References: <341705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341705#issuecomment-2410613104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unsandboxed aarch64-darwin I'm getting this
```
Totals:
  Tests run:              622
  Tests failed:             1
  Assertions checked:29963628
  Assertions failed:        6
  Skips reported:          54

Failing tests:
  3: test_acl_platform_nfs4 (6 failures)
```
(when picking this update atop the current nixpkgs master)
