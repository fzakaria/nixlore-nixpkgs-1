From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyside6-essentials: init at 6.7.0
Date: Fri, 24 Nov 2023 22:59:49 +0000
Message-ID: <269569.r1748462595@nixpkgs.nixlore.dev>
In-Reply-To: <269569@nixpkgs.nixlore.dev>
References: <269569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269569#pullrequestreview-1748462595
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this should be built from source instead. I have a suspicion it's already being built by the pyside6 derivation, just not getting installed properly (and I suppose it should be installed in its own output if so)
