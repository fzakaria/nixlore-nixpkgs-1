From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Add appdirs to propagatedBuildInputs
Date: Wed, 25 Jun 2025 17:18:18 +0000
Message-ID: <412129.c3005569221@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129#issuecomment-3005569221
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to repro the issue, but `nix-shell -p qmk --pure` followed with `qmk` as per the top post doesn't reproduce. I haven't used qmk for quite a few years now; how can I repro the issue?

I'm checking mostly because I can't find appdirs in [the requirements.txt file](https://github.com/qmk/qmk_firmware/blob/master/requirements.txt); so I'm a bit surprised about this.
