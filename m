From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Fri, 19 Jul 2024 06:41:44 +0000
Message-ID: <328350.c2238446477@nixpkgs.nixlore.dev>
In-Reply-To: <328350@nixpkgs.nixlore.dev>
References: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350#issuecomment-2238446477
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as i found, this error isn't nixpkgs related as o found "convert" option [here](https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/master/tests/comparators/test_jpeg_image.py?ref_type=heads#L83) and error is pointing on both **WARNING** and **FAILED** while `diffoscope` is running `test_jpeg_image.py`. i feel like this issue needs to be created inside `diffoscope` repository on salsa.
