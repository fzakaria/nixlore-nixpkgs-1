From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sat, 25 Jan 2025 13:54:37 +0000
Message-ID: <375774.c2613973474@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2613973474
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have failed tests though:

```
[  FAILED  ] 6 tests, listed below:
[  FAILED  ] hal_intrin128.int32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.int64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float64x2_CPP_EMULATOR

 6 FAILED TESTS
```
