From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.7.0 -> 4.8.0
Date: Mon, 02 Dec 2024 10:01:15 +0000
Message-ID: <340877.c2511079388@nixpkgs.nixlore.dev>
In-Reply-To: <340877@nixpkgs.nixlore.dev>
References: <340877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340877#issuecomment-2511079388
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Turns out I had tests lying around in a PR already: https://github.com/NixOS/nixpkgs/pull/300009

Dafny "works" because it is able to verify code, but it cannot be executed because it cannot find a dotnet framework and thus cannot compile csharp. See the commented-out "run" test in the above PR for an example that should work.
