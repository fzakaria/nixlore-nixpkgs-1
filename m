From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.s3fs: 2024.9.0 -> 2024.12.0
Date: Mon, 13 Jan 2025 02:23:21 +0000
Message-ID: <368511.c2586062152@nixpkgs.nixlore.dev>
In-Reply-To: <368511@nixpkgs.nixlore.dev>
References: <368511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368511#issuecomment-2586062152
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to enable tests, but I get the following error. s3fs v2024.12.0 appears to be incompatible with fsspec 2024.3.0.
```
s3fs> ============================= test session starts ==============================
s3fs> platform linux -- Python 3.13.1, pytest-8.3.3, pluggy-1.5.0
s3fs> rootdir: /build/s3fs-2024.12.0
s3fs> collected 194 items / 1 error                                                  
s3fs> 
s3fs> ==================================== ERRORS ====================================
s3fs> _______________ ERROR collecting s3fs/tests/derived/s3fs_test.py _______________
s3fs> s3fs/tests/derived/s3fs_test.py:19: in <module>
s3fs>     class TestS3fsPipe(abstract.AbstractPipeTests, S3fsFixtures):
s3fs> E   AttributeError: module 'fsspec.tests.abstract' has no attribute 'AbstractPipeTests'. Did you mean: 'AbstractCopyTests'?
```
