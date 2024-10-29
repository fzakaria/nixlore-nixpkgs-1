From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Tue, 29 Oct 2024 14:01:23 +0000
Message-ID: <351917.c2444362071@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2444362071
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are there three commits? The third one should have been squashed into the first one.

> And why does the third commit touch two packages??


@dotlambda Yes, my bad. I should have squashed the commits into one. Anyway, natsukium squashed them when merging the changes.

This PR modifies two packages: insightface and immich-machine-learning (which depends on insightface and, therefore, should be aware of this change too).
