From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Sat, 28 Dec 2024 07:11:07 +0000
Message-ID: <367594.c2564239477@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564239477
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. so updated the PR to now enable `EIGEN=ON` and parallel tests are disabled. Darwin still defaults to openblas with an option to enable Accelerate. Tests pass with ether option.

this is basically what the initial PR did (default to openblas for darwin) but after spending some time looking at the derivation made a few updates.
