From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 29 Sep 2024 15:56:38 +0000
Message-ID: <342961.c2381407811@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2381407811
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: This may be a red-herring.

I've determined both `upower` and `power-profiles-daemon` are failing due to testing timeout. Disabling their testing suites respectively (as a temporary measure) allows me to successfully build. I will submit a temporary push that removes their testing respectively, so that I can run a `nixpkgs-review` and determine if this "fixes" things.
