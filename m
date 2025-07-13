From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Sun, 13 Jul 2025 21:16:01 +0000
Message-ID: <424105.c3067305613@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3067305613
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering we already have temurin binary packages for bootstrapping, this does feel a bit redundant. You'd have to download Java bootstrapped with temurin to then rebuild temurin. Are there any notable differences between temurin-from-source and openjdk source in Nixpkgs?

If they are really similar, it might be better to instead allow the openjdk package to be customized to match temurin
