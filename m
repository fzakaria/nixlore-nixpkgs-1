From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 12 Apr 2025 13:51:38 +0000
Message-ID: <398141.c2798839953@nixpkgs.nixlore.dev>
In-Reply-To: <398141@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#issuecomment-2798839953
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks performed are as follows:
* built on x86_64-linux up to: `lixPackageSets.git.lix.passthru.tests`, `lixPackageSets.git.nix-fast-build`, `pkgsStatic.lixPackageSets.git.lix` `pkgsCross.aarch64-multiplatform.lixPackageSets.git.nix-fast-build`
* evaluated my entire configuration with it

Updates roughly once a week with the same testing are planned. Please tell me if I missed some things I should test and I can add it to the list. (Unfortunately anything Darwin is not possible for me since I do not have appropriate hardware.)
