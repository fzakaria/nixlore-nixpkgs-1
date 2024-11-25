From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 0.30.1 -> 0.33.1
Date: Mon, 25 Nov 2024 00:18:45 +0000
Message-ID: <357412.r2456905607@nixpkgs.nixlore.dev>
In-Reply-To: <357412@nixpkgs.nixlore.dev>
References: <357412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357412#pullrequestreview-2456905607
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you update this from `gradle_7` to `gradle` or `gradle_8`? Upstream has been using it [since v1.0.1](https://github.com/Stirling-Tools/Stirling-PDF/commit/250c317155a4eca056c9113d0498a99d2f9aa32a), and I'm [trying to remove uses of Gradle 7 to make the removal easier when Gradle 9 is inevitably released](https://github.com/NixOS/nixpkgs/issues/358845).

~~The only reason I ask here is because `deps.json` will need to be updated.~~ (Ignore that, I mixed this up with Maven.) This is **non-blocking**, and I'm happy to make a followup that does the upgrade.
