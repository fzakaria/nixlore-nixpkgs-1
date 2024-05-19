From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hercules-ci-*: update
Date: Sun, 19 May 2024 13:39:10 +0000
Message-ID: <312878.c2119242424@nixpkgs.nixlore.dev>
In-Reply-To: <312878@nixpkgs.nixlore.dev>
References: <312878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312878#issuecomment-2119242424
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you are right hercules-ci-agent builds just fine on haskell-updates even though the cachix bump is included there.
I think the haskell-updates branch is in really good shape right now. Maybe we can just merge it quickly instead of doing this high volume fix?
@ncfavier what do you think?
