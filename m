From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Tue, 15 Jul 2025 22:10:23 +0000
Message-ID: <424105.c3075899534@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3075899534
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any notable differences between temurin-from-source and openjdk source in Nixpkgs?

Temurin is arguably the best community-supported version of OpenJDK. By _best_ I mean having the most testing, the longest maintenance window, both community and commercial support, etc.

If there were to be but one source-provenance build maintained by Nix, IMO it should be Temurin. But in practice, we'll want the vanilla OpenJDK builds, too. In general, Open Source Java projects will want to use OpenJDK builds early in the release cycle for a given JDK version and then switch to Temurin when the Temurin-supported builds become available.
