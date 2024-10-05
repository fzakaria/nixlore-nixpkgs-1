From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sat, 05 Oct 2024 09:20:52 +0000
Message-ID: <345954.c2394993510@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2394993510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made some commits that removed the test-runner-related Nix expressions. You can cherry-pick them into this pull request.
> 
> [GaetanLepage/nixpkgs@xrootd...ShamrockLee:xrootd-remove-test-runner](https://github.com/GaetanLepage/nixpkgs/compare/xrootd...ShamrockLee:xrootd-remove-test-runner)

Thanks a lot ! I pulled your changes in here.



> The `doCheck = false` setting reflects the status quo. Enabling it would be good, but the work might not be trivial.

Do you think we can merge without them ?
