From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Tue, 29 Oct 2024 08:19:28 +0000
Message-ID: <351917.c2443536815@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2443536815
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please take a look at ofborg build failure

I fixed the aarch64-linux tests by disabling them on the insightface package (as I said, the command is completely broken inside the nix sandbox environment, but once it has access to /sys, it works as expected).

The x86_64-linux and darwin tests already appeared to be broken(https://github.com/NixOS/nixpkgs/pull/349922/checks?check_run_id=31919183071)
