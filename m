From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sun, 16 Feb 2025 22:19:06 +0000
Message-ID: <375774.c2661644457@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2661644457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any idea why the following tests fail according to ofborg in opencv4?


```
[  FAILED  ] 6 tests, listed below:
[  FAILED  ] hal_intrin128.int32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.int64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float64x2_CPP_EMULATOR
```
