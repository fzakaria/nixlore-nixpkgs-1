From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Sat, 15 Mar 2025 13:38:44 +0000
Message-ID: <382395.c2726563111@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2726563111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still have no idea what's wrong and it seems to me like maintaining these tests is going to be extremely time-consuming as there are some issues regarding flakiness upstream, which might be somehow affecting us as well, for example, here is an issue for the test timing out for me: [restatedev/restate#2905](https://github.com/restatedev/restate/issues/2905)
> 
> I have manually tested a two-node local setup and it seems to be working as intended and there are no WARNs or ERRORs logged, so I doubt there is something broken about the way we build the package.
> 
> @musjj I think we could try ignoring these 2 tests I have mentioned earlier and bump the version to 1.2.2 for now. There still might be more issues to be found in ofborg though.

Disabling flaky tests is a perfectly valid approach.
