From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] remove all `src = ./.` entries that unintentionally include their own `.nix` files
Date: Mon, 08 Apr 2024 18:34:12 +0000
Message-ID: <301014.c2043418362@nixpkgs.nixlore.dev>
In-Reply-To: <301014@nixpkgs.nixlore.dev>
References: <301014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301014#issuecomment-2043418362
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we can use the new [`lib.fileset`](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-fileset) library ([tutorial](https://nix.dev/tutorials/file-sets)) to fix this now!
