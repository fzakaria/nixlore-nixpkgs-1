From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 11:17:56 +0000
Message-ID: <424754.r3147746008@nixpkgs.nixlore.dev>
In-Reply-To: <424754@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#pullrequestreview-3147746008
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't run darwin apps, so i can't test the actual app. The nix changes look mostly sane, though the `pname` ref should be cleaned up. The commit order looks fine, these are distinct changes, i see no good reason why they should be squashed.
