From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.deap: fix build
Date: Tue, 21 Nov 2023 03:11:27 +0000
Message-ID: <268633.c1820144478@nixpkgs.nixlore.dev>
In-Reply-To: <268633@nixpkgs.nixlore.dev>
References: <268633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268633#issuecomment-1820144478
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're running the test via `unittests` why do you need `pytestCheckHook`?

I had added `pytest` initially since that was a missing dependency causing the build to fail. Wasn't aware that the hook didn't need to co-exist with a `checkPhase`; in hindsight, it makes a lot of sense lol.
