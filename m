From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 18:21:02 +0000
Message-ID: <424180.c3079766489@nixpkgs.nixlore.dev>
In-Reply-To: <424180@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#issuecomment-3079766489
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM % the adga2hs business; I trust your judgement if you deem it acceptable to merge before that package has an update.

Note that this PR does not update Agda; the update is already in `haskell-updates`, so agda2hs is already broken there.
