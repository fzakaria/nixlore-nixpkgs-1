From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Sat, 15 Feb 2025 15:30:16 +0000
Message-ID: <381219.c2660972192@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#issuecomment-2660972192
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where you got that test case fail, I'm guessing from building locally, because ofborg failed the test on case 39 [this time](https://logs.ofborg.org/?attempt_id=b86ec841-44a4-4d1d-b8bb-2673245806d5&key=nixos%2Fnixpkgs.381219) and case 40 [last time](https://logs.ofborg.org/?attempt_id=55a0c60a-4a5e-4be5-8d67-dddae5db2e50&key=nixos%2Fnixpkgs.381219).
The tests were not ran when doCheck was commented.
I've made an issue in the flac repository about this.
What could be done is either wait for a fix(v1.5.1), merge it as it is even tho it won't build on aarch64(maybe for the better if tests fail), disable the checks or disable the checks only for aarch64.
