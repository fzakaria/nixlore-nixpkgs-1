From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.nifty8: 8.5.4 -> 8.5.6
Date: Sat, 01 Mar 2025 13:34:00 +0000
Message-ID: <386061.c2692205625@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061#issuecomment-2692205625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That looks perfect - thank you.
> 

Thanks! Can you approve the PR maybe?

> I will put the linux-aarch64 failure on my todo long list.
> 

Ok great :)

> Not sure about the failing darwin tests though. I do not have access to a darwin machine to fix this.

They are unrelated. The test actually crashes `Fatal Python error: Aborted` when running some `matplotlib` function.
This has happened all over the python package set.
There is not much to do about this on the `nifty8` side.
