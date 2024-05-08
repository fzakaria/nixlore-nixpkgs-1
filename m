From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: async-profiler-2.9
Date: Wed, 08 May 2024 10:48:56 +0000
Message-ID: <295642.c2100299148@nixpkgs.nixlore.dev>
In-Reply-To: <295642@nixpkgs.nixlore.dev>
References: <295642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295642#issuecomment-2100299148
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Filed a new issue in the upstream: async-profiler/async-profiler#927. For now we can just use Java 19 until the minimum compatible Java version is bumped~~

This is actually fixed upstream in v3.0. Will package that instead
