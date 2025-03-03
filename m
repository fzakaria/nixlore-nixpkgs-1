From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.52.1 -> 2.52.4
Date: Mon, 03 Mar 2025 18:22:09 +0000
Message-ID: <386264.c2695210338@nixpkgs.nixlore.dev>
In-Reply-To: <386264@nixpkgs.nixlore.dev>
References: <386264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386264#issuecomment-2695210338
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the `go` input also 1.24? If not then my question would be: do we expect to upgrade to a version of a tool that supports a language version newer than what is currently in Nixpkgs?

@cideM There are other tools that use `buildGo124Module` already. A project that uses mockery doesn't need to be using Go 1.24 to use the latest version of mockery, but mockery does need to be compiled with Go 1.24 to support projects that also use 1.24.

I am happy to update the test script to use Go version to 1.24 as well though if you think that's better. The script doesn't use Go 1.24 features though, so it should be safe to use with the default Go version.
