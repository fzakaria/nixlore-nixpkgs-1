From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: 0.6.0 -> 0.7.1
Date: Fri, 28 Feb 2025 21:52:33 +0000
Message-ID: <385875.c2691608355@nixpkgs.nixlore.dev>
In-Reply-To: <385875@nixpkgs.nixlore.dev>
References: <385875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385875#issuecomment-2691608355
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently [fails](https://github.com/NixOS/nixpkgs/pull/385875/checks?check_run_id=38009698515) to build in ofborg due to `forward-dll`

I see, I think the only officially supported architecture by upstream is x86_64 Linux. I will look into how to specify that in the package metadata.
