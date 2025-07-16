From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Wed, 16 Jul 2025 08:13:04 +0000
Message-ID: <424105.c3077484505@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3077484505
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering we already have temurin binary packages for bootstrapping, this does feel a bit redundant. You'd have to download Java bootstrapped with temurin to then rebuild temurin.

My understanding is that GUIX builds version _n_ of OpenJDK with version _n-1_. I don't know the technical details or whether this is feasible for Nixpkgs, but ideally it should be possible to build either OpenJDK _n_ or Temurin _n_ with either OpenJDK _n-1_ or Temurin _n-1_. (I don't think GUIX does anything with Temurin.)
