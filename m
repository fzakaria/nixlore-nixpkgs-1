From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: update stackage and hackage
Date: Tue, 16 Apr 2024 21:20:00 +0000
Message-ID: <302932.c2059940357@nixpkgs.nixlore.dev>
In-Reply-To: <302932@nixpkgs.nixlore.dev>
References: <302932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302932#issuecomment-2059940357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Seems like this is a flaky test failure as I can't reproduce it anymore. I've restarted the offending jobs (at least in `trunk-combined`), hopefully that's going to be that.

Sorry we did not catch this – we've stopped monitoring darwin closely a while ago as we lack the maintainers for that platform. I'll figure something out that at least the channel blocking jobs get more eyes.

Edit: Was flaky indeed: <https://hydra.nixos.org/build/255668196#tabs-summary>.
