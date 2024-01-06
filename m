From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Sat, 06 Jan 2024 02:21:25 +0000
Message-ID: <268394.c1879501616@nixpkgs.nixlore.dev>
In-Reply-To: <268394@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#issuecomment-1879501616
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linux_testing_bcachefs` is extremely buggy, I spent a solid month with Kent tracking down many issues in the rebalance and copygc paths, `linux_testing` is far more reliable at this stage, I think we should remove `linux_testing_bcachefs` and replace it with `linux_testing` (providing a synonym) and then `_latest`, remove unsupported kernels ASAP. We happily remove EOL kernels from stable, this would be no different.
