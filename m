From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_24: Fix FOD hash for 2.24.15
Date: Tue, 08 Jul 2025 07:15:36 +0000
Message-ID: <423312.c3047657651@nixpkgs.nixlore.dev>
In-Reply-To: <423312@nixpkgs.nixlore.dev>
References: <423312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423312#issuecomment-3047657651
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.srcVersion` actually caught that!
https://github.com/NixOS/nixpkgs/runs/44819009324
- but https://github.com/NixOS/ofborg/issues/629
