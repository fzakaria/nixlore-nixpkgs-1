From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 15:56:53 +0000
Message-ID: <419302.c2997027024@nixpkgs.nixlore.dev>
In-Reply-To: <419302@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#issuecomment-2997027024
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sandydoo are you sure this will conflict?

Otherwise change like this doesn't necessary need to go to haskell-updates. It has no impact on anything other from haskellPackages and doesn't depend on changes in the branch. So normal process is to merge these to master.

If there is a real danger of conflits that might change things.
