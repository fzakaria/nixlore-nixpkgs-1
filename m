From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monado: upstream missing tooling
Date: Mon, 04 Mar 2024 22:16:35 +0000
Message-ID: <293301.c1977563325@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301#issuecomment-1977563325
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm. Not quite sure about this. Where have you read about this? :O

I couldn't find much documentation for 'packages that are required for development but not for building' at all. In `shell.nix`, the only place that really makes makes sense to them it in is `nativeBuildInputs`. The proposed monado `shell.nix` file piggybacks off of `nixpkgs` for the `buildInputs` and `nativeBuildInputs`, since the maintainers are considering adding the `shell.nix` file but don't want to have to maintain it.

Is there a better place to put this? Should I make an RFC to have a standard for this sort of thing?
