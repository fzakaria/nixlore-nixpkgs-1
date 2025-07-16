From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Wed, 16 Jul 2025 09:16:04 +0000
Message-ID: <424105.c3077697540@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3077697540
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> building OpenJDK directly for the distribution is (to my knowledge) by far the most common for Linux distros.

It looks like that is true for Debian and GUIX, as I looked earlier.


> As best as I can see, building temurin ourselves doesn't really offer much benefit

Yeah, maybe the benefits of Temurin only apply to people downloading binaries (e.g. via SDKMAN!) I guess I need to understand the Nix build process for both OpenJDK and Temurin. I know that Temurin did add JFR support to JDK 8 where OpenJDK doesn't have it. Temurin also offers an open-source test framework, unlike the Oracle/OpenJDK TCK.
