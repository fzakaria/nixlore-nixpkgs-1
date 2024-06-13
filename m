From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 10:08:30 +0000
Message-ID: <319522.c2165208925@nixpkgs.nixlore.dev>
In-Reply-To: <319522@nixpkgs.nixlore.dev>
References: <319522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319522#issuecomment-2165208925
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj where is this order you are referring to defined?

![image](https://github.com/NixOS/nixpkgs/assets/5861043/897a3e56-6e03-4466-8dcf-8f13ccb1b98b)
https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

By defined, if you meant mandatory, I don't know, likely isn't. But it is usual to list entries by [phases order](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases) which is the order of execution. The phases are hooks that happens in sequence. Errors also shows up in sequence too. In case, you don't want to do this, no problem.
