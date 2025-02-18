From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Tue, 18 Feb 2025 14:54:41 +0000
Message-ID: <375144.c2665951768@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2665951768
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke ``python3Packages.imbalanced-learn`` as dependency ``python3Packages.sklearn-compat`` was not added. 

https://github.com/NixOS/nixpkgs/pull/376175/commits/52270a87549818b860e02148225cf2a08a7dd622 adds ``sklearn-compat`` but 2 tests still fail on ``imbalanced-learn``.
