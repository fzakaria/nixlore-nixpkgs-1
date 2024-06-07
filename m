From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mujoco: 3.1.5 -> 3.1.6
Date: Fri, 07 Jun 2024 07:53:54 +0000
Message-ID: <317365.c2154293976@nixpkgs.nixlore.dev>
In-Reply-To: <317365@nixpkgs.nixlore.dev>
References: <317365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317365#issuecomment-2154293976
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It gets stuck and times out when running tests~~

Not this time, i may have misremembered. This is the issue
```
torchrl> FAILED test/test_helpers.py::test_timeit - assert 1.9335643768310546 < 1
```
