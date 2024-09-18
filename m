From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Wed, 18 Sep 2024 10:24:15 +0000
Message-ID: <342749.c2358093974@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#issuecomment-2358093974
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging-next, as `autobahn` depends on some of the `ethereum` base packages for their [XBR](https://autobahn.readthedocs.io/en/latest/xbr.html) integration and therefore triggers a lot of rebuilds.
