From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-polaris: 8.5.5 -> 9.3.0
Date: Tue, 10 Sep 2024 13:32:20 +0000
Message-ID: <340925.c2340801243@nixpkgs.nixlore.dev>
In-Reply-To: <340925@nixpkgs.nixlore.dev>
References: <340925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340925#issuecomment-2340801243
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove `packr` dependency and a `preBuild` step (see https://github.com/FairwindsOps/polaris/pull/1035). I have even done than in my previous PR (https://github.com/NixOS/nixpkgs/pull/296588), but it was never merged...
