From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Tue, 01 Jul 2025 20:52:58 +0000
Message-ID: <356502.c3025474584@nixpkgs.nixlore.dev>
In-Reply-To: <356502@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#issuecomment-3025474584
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! I got a little confused about the different release-schedules for nixpkgs, nix-darwin and home-manager and ended up totally forgetting to follow through on this. 

I have now created PRs for the two major downstream consumers of this API:

* https://github.com/nix-darwin/nix-darwin/pull/1529
* https://github.com/nix-community/home-manager/pull/7356
