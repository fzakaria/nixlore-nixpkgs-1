From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.9 -> 2.0.12
Date: Thu, 22 May 2025 13:06:50 +0000
Message-ID: <409742.c2901166947@nixpkgs.nixlore.dev>
In-Reply-To: <409742@nixpkgs.nixlore.dev>
References: <409742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409742#issuecomment-2901166947
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the tests fail on `x86_64-linux`:
```
Summary of Failures:

24/36 uefi-self-test                 FAIL            0.14s   killed by signal 6 SIGABRT

Ok:                 35
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0
```
