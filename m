From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gawkextlib.haru: fix compilation errors due to typos fixed in libharu
Date: Fri, 01 Dec 2023 19:30:54 +0000
Message-ID: <271510.c1836659665@nixpkgs.nixlore.dev>
In-Reply-To: <271510@nixpkgs.nixlore.dev>
References: <271510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271510#issuecomment-1836659665
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I just realized I only stumbled over this because I accidentally opened an old review tools report [1] [2], where this build is still failing (nixos:release-23.05). I'm not all to familiar with Nixpkg's policies w.r.t. fixing build issues in old release branches -- but I checked to be sure, and the build for release 23.05 could also be fixed if this were to be backported.

[1]: https://malob.github.io/nix-review-tools-reports/nixos:release-23.05/nixos_release-23.05_1802431.html
[2]: https://hydra.nixos.org/build/240304818#tabs-summary
