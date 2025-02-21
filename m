From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.10.0 -> 0.10.2
Date: Fri, 21 Feb 2025 14:53:31 +0000
Message-ID: <379553.c2674763227@nixpkgs.nixlore.dev>
In-Reply-To: <379553@nixpkgs.nixlore.dev>
References: <379553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379553#issuecomment-2674763227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test fails on my machine:
> 
> ```
>  > FAILED test/test_fusion_op.py::TestFusionOp::test_recursive_pad - AssertionError: 2.1376906810000946 not less than 2.0
> ```

Get a faster machine then.

Kidding, I'll mark it as flaky.
