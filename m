From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] stdenv and base packages: fix with __structuredAttrs enabled
Date: Sun, 23 Aug 2026 21:13:24 +0000
Message-ID: <263773.c5388494067@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773#issuecomment-5388494067
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through every commit in this PR and found the ones that were still relevant/haven't been done elsewhere:
* 1bc26c267ea4b5f325b1e5fe670593b2b5418818 (Only trivial-builders)
* 06946551d78110714ec0bf96d5294f12b0181812 (Don't understand why this is needed?)
* 973714400f6496ded2731062e73762f2884fe08d (Ditto)
* b22879877ca5305f08a582177dc384b23f5e9b00
* 1547b5591903249235985eb3a6c2058d23853489 (Maybe unnecessary?)
* 835db159691819b3a0b087db30180f83366eea8c
* c1a0395b007b7b3fb6dd7db5c96edd6156e62a95 (only `move-qt-dev-tools.sh`)
