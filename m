From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swi-prolog: rename from swiProlog, 9.2.6 -> 9.2.7, fix extraPacks
Date: Sat, 07 Sep 2024 14:42:39 +0000
Message-ID: <340314.c2335301722@nixpkgs.nixlore.dev>
In-Reply-To: <340314@nixpkgs.nixlore.dev>
References: <340314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340314#issuecomment-2335301722
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet fails on this 'new' package not going into `by-name`. As this is not a new package definition, but just a rename of an existing package, I'm assuming this is not an actual problem.
