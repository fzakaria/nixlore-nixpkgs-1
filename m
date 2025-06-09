From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Mon, 09 Jun 2025 17:56:13 +0000
Message-ID: <415265.c2956522493@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2956522493
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RossSmyth 

First of all: thanks for the review!
I changed most points and commented on the rest of them.

To your question regarding the `mainProgram`: I assume the majority of users want to run a query with the cli tool, not host their own server.
Thus, to improve the UX for this usecase this attribute was set, allowing users to run `nix run nixpkgs#icann-rdap nixos.org` to get query results.
