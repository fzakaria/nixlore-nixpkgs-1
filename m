From: "mem101296" <mem101296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure:
Date: Fri, 14 Jun 2024 16:19:46 +0000
Message-ID: <319850.c2168354181@nixpkgs.nixlore.dev>
In-Reply-To: <319850@nixpkgs.nixlore.dev>
References: <319850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319850#issuecomment-2168354181
X-GitHub-Login: mem101296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved it, closing.

I removed:

`systems.url = "github:nix-systems/default-linux";`
`inputs.systems.follows =...`

From nix.flake and I was able to build.
