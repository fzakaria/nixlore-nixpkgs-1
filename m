From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 29 Feb 2024 22:03:12 +0000
Message-ID: <292149.c1972045628@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1972045628
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kupac fyi tried to split overrides up in `packagesWithNativeBuildInputs` and the `arrow-cpp` `otherOverrides = old: new:` code in `otherOverrides` section. didn't work, so i'm keeping it how it is.

i tried it here, and it worked: https://github.com/Kupac/nixpkgs/commit/afcc24e5032c8bffc7d27e985a4f5efa8b135e4c but I don't know if it still works on darwin. Feel free to pull it in
