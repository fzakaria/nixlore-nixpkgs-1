From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Sun, 25 May 2025 12:26:16 +0000
Message-ID: <410379.c2907796565@nixpkgs.nixlore.dev>
In-Reply-To: <410379@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#issuecomment-2907796565
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How could we test the `rucio` package?
> 
> It needs to be configured to authenticate to a specific instance (provide a `$RUCIO_HOME/etc/rucio.cfg`). I couldn't find examples of any that are generally accessible.

The documentation suggests that the upstream provides [docker containers containg a demo RUCIO setup](https://rucio.github.io/documentation/operator/setting_up_demo/). We could probably define some NixOS tests based on such setup.

Considering the amount of work needed for such tests, we could implement it in future PRs.
