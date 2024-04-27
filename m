From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Sat, 27 Apr 2024 07:28:33 +0000
Message-ID: <305638.c2080399496@nixpkgs.nixlore.dev>
In-Reply-To: <305638@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#issuecomment-2080399496
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good catch! But thats not the case on nix, we use thr same xml lib as in linux. Maybe there's something in the test code that expects the apple lib on darwin.
