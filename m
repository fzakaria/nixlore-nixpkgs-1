From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.loguru: speed-up tests phase
Date: Sat, 15 Jun 2024 10:51:25 +0000
Message-ID: <317334.c2169300288@nixpkgs.nixlore.dev>
In-Reply-To: <317334@nixpkgs.nixlore.dev>
References: <317334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317334#issuecomment-2169300288
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the [test](https://github.com/wolph/python-utils/blob/f6d7e13b9f1d037046a9789c0cf70fcd25b12214/_python_utils_tests/test_time.py#L28), it strikes me as timing sensitivity/flakyness. How did you produce the failure?
