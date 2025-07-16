From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Wed, 16 Jul 2025 08:18:51 +0000
Message-ID: <424105.c3077500484@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3077500484
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a counterexample, Arch Linux doesn't have Temurin in its main repository at all, only the AUR. Temurin is the default for binary downloads, like SDKMAN, but building OpenJDK directly for the distribution is (to my knowledge) by far the most common for Linux distros.

As best as I can see, building temurin ourselves doesn't really offer much benefit, but does add yet another JDK distribution to maintain. And unless I'm missing something, temurin is identical to OpenJDK, so making it the default wouldn't change anything outside of adding another layer of small patches to incorporate.

I'm not against adding new packages, but for Temurin the main benefit is it being A Binary Release, as opposed to a materially different distribution to build. If there is a reason to build specifically Temurin ourselves then that's fine, but so far I don't understand what it would accomplish.
