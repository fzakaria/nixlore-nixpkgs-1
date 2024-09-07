From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-cpufreq: 2.3.0 -> 2.4.0
Date: Sat, 07 Sep 2024 11:31:07 +0000
Message-ID: <339771.c2335158914@nixpkgs.nixlore.dev>
In-Reply-To: <339771@nixpkgs.nixlore.dev>
References: <339771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339771#issuecomment-2335158914
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is odd why disko is being included in the results for the build. Going to look into this a bit more.

I would imagine its beacuse disko needs `nixos-install-tools` and this package has always seemed to trigger `nixos-install-tools` and `tests.nixos-functions.nixos-test` to build
