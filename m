From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: unbreak enableWebService
Date: Fri, 03 May 2024 19:02:15 +0000
Message-ID: <308824.c2093603162@nixpkgs.nixlore.dev>
In-Reply-To: <308824@nixpkgs.nixlore.dev>
References: <308824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308824#issuecomment-2093603162
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz I am not really a fan of this PR. Instead of reverting to a very old java version, i would prefer to use wsimport from JAX-WS (not packaged in nix yet) or removing the enableWebService flag.

We can also do this. JDK 8 is still supported so I was not too concerned, but using a more recent version and the JAX-WS tooling would also be an option.

Do you have some cycles to package JAX-WS?
