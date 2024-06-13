From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 12:03:47 +0000
Message-ID: <319522.c2165461524@nixpkgs.nixlore.dev>
In-Reply-To: <319522@nixpkgs.nixlore.dev>
References: <319522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319522#issuecomment-2165461524
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree, I prefer the `with;` syntax as-is.

Not a blocker. But to clarify, nested `with` suggestion is not based on syntax, but in avoiding issues in static analysis and some quirks like:
https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
