From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.17 -> 8.20
Date: Fri, 17 Nov 2023 03:09:04 +0000
Message-ID: <263014.c1815679263@nixpkgs.nixlore.dev>
In-Reply-To: <263014@nixpkgs.nixlore.dev>
References: <263014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263014#issuecomment-1815679263
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wineWow64Packages fix for Darwin was pretty easy. I have nixpkgs-review running on both Darwin and Linux. Once they’re done, I’ll push an update to this PR with the staging hash and Darwin fixes. (And since staging-next hit master, Darwin should also build again.)
