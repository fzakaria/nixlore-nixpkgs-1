From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Mon, 18 Mar 2024 02:11:57 +0000
Message-ID: <289587.c2002752469@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#issuecomment-2002752469
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, I'd consider this to be kinda small. I don't see anything bad and I'm testing this on an M1 Pro running NixOS. Only thing I can think of is adding `bolt_17` and `bolt_16` as aliases to the `bolt` packages in `llvmPackages_16/17`. I also didn't see it run any sort of tests, maybe getting it to run tests would be good.
