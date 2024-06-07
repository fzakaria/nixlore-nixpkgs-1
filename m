From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: fan out the cache during check phase
Date: Fri, 07 Jun 2024 23:49:33 +0000
Message-ID: <318001.c2155702539@nixpkgs.nixlore.dev>
In-Reply-To: <318001@nixpkgs.nixlore.dev>
References: <318001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318001#issuecomment-2155702539
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED test/unit/test_disk_tensor.py::TestDiskTensor::test_simple_read - assert [0, 0, 0, 0, 0, 0, ...] == [16, 17, 18, 19, 20, 21, ...]
FAILED test/unit/test_disk_tensor.py::TestDiskTensor::test_simple_read_bitcast - AssertionError: can't reopen Disk tensor with larger size, opened with 256,...
```

back to the drawing board.
