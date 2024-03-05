From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 05 Mar 2024 17:11:26 +0000
Message-ID: <289865.c1979250873@nixpkgs.nixlore.dev>
In-Reply-To: <289865@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#issuecomment-1979250873
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this should've been merged yet as the build still hangs on the tests in `debugpy`. Maybe if we could make sure all the free packages (i.e. everything except `pypemicro` I think) are actually built by hydra this would've been okay.
