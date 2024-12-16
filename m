From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Mon, 16 Dec 2024 03:36:14 +0000
Message-ID: <362234.c2544485922@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2544485922
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the test `io_async_hh_wheel_timer_test.HHWheelTimerTest.CancelTimeout` seems to fail on hydra occasionally.
https://cache.nixos.org/log/aana8a68z8yd00pkyqj668diwp35phsw-folly-2024.11.18.00.drv
think it is usually on aarch64 linux that I've seen it fail and suspect it is just due to system load.
