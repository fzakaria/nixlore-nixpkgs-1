From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] LPCNet: 0.5 -> 0.5-unstable-2025-01-19
Date: Tue, 06 May 2025 08:28:43 +0000
Message-ID: <404338.c2853699133@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338#issuecomment-2853699133
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. At least from the code, `sox` is clearly required. I also checked [the logs for x86_64-linux](https://hydra.nixos.org/build/296111869/nixlog/1), and the tests were indeed run, but when I entered the x86_64-linux build environment to inspect, `sox` was missing.
