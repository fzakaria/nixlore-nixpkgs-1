From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Fri, 20 Sep 2024 07:51:14 +0000
Message-ID: <342529.c2363058141@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2363058141
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative question to answer is should we be more aggressive about merging packages that come with "legal baggage" designed to make these packages (and their reverse dependencies) more expensive to maintain?..

We need CI, if we acknowledge the maintainer time to be our scarcest resource.
Then a private cachix for unfree-non-redistributable is more or less a lowerbound on the cost of keeping such packages and their reverse-dependencies in the tree.
