From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.1-unstable-2024-01-30 -> 1.14.4
Date: Tue, 09 Apr 2024 08:32:34 +0000
Message-ID: <299660.c2044443728@nixpkgs.nixlore.dev>
In-Reply-To: <299660@nixpkgs.nixlore.dev>
References: <299660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299660#issuecomment-2044443728
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR to fix the casting is in https://github.com/DisplayLink/evdi/pull/460

I can change the PR here to add the patch:

```
patches = [
  (fetchpatch {
    url = "https://patch-diff.githubusercontent.com/raw/DisplayLink/evdi/pull/460.patch";
    hash = "sha256-pCktuoDF20j+x/ax4Ye/WDdP3c5h9i6krTmpRs9AtXE=";
  })
];
```
