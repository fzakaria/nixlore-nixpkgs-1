From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] remove all `src = ./.` entries that unintentionally include their own `.nix` files
Date: Wed, 26 Jun 2024 01:13:50 +0000
Message-ID: <301014.c2190328724@nixpkgs.nixlore.dev>
In-Reply-To: <301014@nixpkgs.nixlore.dev>
References: <301014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301014#issuecomment-2190328724
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinidoge and I fixed fetchYarnDeps unaware of this tracking issue. It appears to have been missed in this list somehow, perhaps your regex needs updating.

https://github.com/NixOS/nixpkgs/pull/319623
