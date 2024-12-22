From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 1.34.2 -> 1.37.0
Date: Sun, 22 Dec 2024 13:17:34 +0000
Message-ID: <364971.c2558454100@nixpkgs.nixlore.dev>
In-Reply-To: <364971@nixpkgs.nixlore.dev>
References: <364971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364971#issuecomment-2558454100
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between https://github.com/usebruno/bruno/compare/fd22ff89625c88150f4debf1d0b2ff5c200940e0...bb18c532da823c6854b7f82bb919462a754c9830, `@next/swc-...` got removed when updating package-lock.json, so we can't build v1.36.1 and I'm only bumping it to v1.36.0.

I'll wait until another upstream maintainer fixes the lockfiles as that happened many times, but feel free to convince them to not break it over and over again.
