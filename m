From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 04:55:46 +0000
Message-ID: <347769.c2406554100@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2406554100
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman Thanks for these report, it's indeed weird. How do you run darwin builds from linux and vice versa, is it just a new version of nixpkgs review, if so how does that work?

Maybe related: https://github.com/NixOS/nixpkgs/pull/319759#pullrequestreview-2118334260
TLDR: the nix builder on darwin can use user installed homebrew packages, so the same nix package build can differ on on multiple darwin machines.
