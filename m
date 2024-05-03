From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: unbreak enableWebService
Date: Fri, 03 May 2024 16:13:17 +0000
Message-ID: <308824.c2093318621@nixpkgs.nixlore.dev>
In-Reply-To: <308824@nixpkgs.nixlore.dev>
References: <308824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308824#issuecomment-2093318621
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz I am not really a fan of this PR. Instead of reverting to a very old java version, i would prefer to use wsimport from JAX-WS (not packaged in nix yet) or removing the enableWebService flag.
