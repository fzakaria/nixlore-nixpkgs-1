From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Wed, 22 Nov 2023 09:53:32 +0000
Message-ID: <269077.c1822440764@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-1822440764
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I guess this needs something similar to 71a741517a6f9? I don't think it is worth to start backporting this stuff to 23.05 now though.

@axelkar Can you please check if `master` is affected by your issue and report the nixpkgs revision you are testing here?
