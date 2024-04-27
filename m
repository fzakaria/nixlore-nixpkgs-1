From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Sat, 27 Apr 2024 14:26:49 +0000
Message-ID: <305638.c2080782478@nixpkgs.nixlore.dev>
In-Reply-To: <305638@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#issuecomment-2080782478
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, good catch! But thats not the case on nix, we use thr same xml lib as in linux. Maybe there's something in the test code that expects the apple lib on darwin.

yes it seems in test code: 

> Ah, good catch! But thats not the case on nix, we use thr same xml lib as in linux. Maybe there's something in the test code that expects the apple lib on darwin.

seems to happen here according to the logs: https://github.com/sbmlteam/libsbml/blob/ec444e9eab9a94ca84d23efbc0394db69536beca/CMakeModules/FindLIBXML.cmake#L137C1-L142
