From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torch cannot initialize CUDA
Date: Sat, 06 Jan 2024 03:56:43 +0000
Message-ID: <278976.c1879527083@nixpkgs.nixlore.dev>
In-Reply-To: <278976@nixpkgs.nixlore.dev>
References: <278976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278976#issuecomment-1879527083
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking.
It is good to know that it is at least probably caused by my environment.

Regarding saxpy, I've never written code for that layer, so I couldn't try it right away.

Regarding `LD_DEBUG=libs`, I attached a succeeded and a failed log below, but I did not see any difference between them.
succeeded log: https://gist.github.com/natsukium/bcf37476eb8d702023585d33e80fb3fb
failed log: https://gist.github.com/natsukium/889a4734db67ba1ada84793af33c8358

I also attached a `strace` log, but the log is too long to check.
succeeded log: https://gist.github.com/natsukium/1a4849df37d881890f5988ef1c4efa6a
failed log: https://gist.github.com/natsukium/2a996f4d3e27e720de2c6374d8867ad1

I will first try to find the smallest configuration that reproduces the problem.
