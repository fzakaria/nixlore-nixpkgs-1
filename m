From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: unstable-2023-06-28 -> 1.3.1
Date: Wed, 15 Nov 2023 21:00:55 +0000
Message-ID: <265820.c1813255311@nixpkgs.nixlore.dev>
In-Reply-To: <265820@nixpkgs.nixlore.dev>
References: <265820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265820#issuecomment-1813255311
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably consider updating our `linux_testing_bcachefs` at some point soon... I had some [really bad experiences](https://github.com/koverstreet/bcachefs/issues/608) with our patches-on-linux-6.4-based bcachefs. Using the upstream nightly (6.7 prerelease) fixed them.

~~Why even keep `linux_testing_bcachefs` around at this point, now that bcachefs is in 6.7-rc1?~~ Nevermind, I missed #267640! Sorry. We can just merge this. :)
