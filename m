From: "A1029384756" <A1029384756@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Odin compiler is broken
Date: Tue, 25 Jun 2024 17:09:09 +0000
Message-ID: <322444.c2189489368@nixpkgs.nixlore.dev>
In-Reply-To: <322444@nixpkgs.nixlore.dev>
References: <322444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322444#issuecomment-2189489368
X-GitHub-Login: A1029384756
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will wait for an tagged release before updating `nixpkgs` to make sure that the version is "semi-official" (i.e. `dev-2024-06a`) and causes no other unknown breaking changes, in the meantime, you can just pull in `default.nix` for Odin and run `callPackage` with the current working commit as your ref
