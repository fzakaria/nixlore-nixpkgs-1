From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Wed, 02 Oct 2024 15:41:46 +0000
Message-ID: <345954.c2389005128@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2389005128
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable functionality test of `xrootd` is included in `xrootd.tests.test-xrdcp`. XRootD should work if the package tests are built successfully.

I have yet to find a way to test the Python binding. It would be good as long as the Python imports test passes, I guess.
