From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asleap: add meta.platforms; modernize; move to by-name
Date: Tue, 05 Nov 2024 14:24:19 +0000
Message-ID: <353744.c2457315000@nixpkgs.nixlore.dev>
In-Reply-To: <353744@nixpkgs.nixlore.dev>
References: <353744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353744#issuecomment-2457315000
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a question, why is this package using a fork that has no extra commits or stars Instead of the original by [joswr1ght](https://github.com/joswr1ght)?

Not sure, I noticed that too but doesn't surprise me since we maintain several derivations that use forks because of support or patches. This was just to resolve the hydra build failures for attempting to build on an unsupported platform.
