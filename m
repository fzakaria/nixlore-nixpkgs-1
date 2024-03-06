From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Wed, 06 Mar 2024 22:02:41 +0000
Message-ID: <292149.c1981880422@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1981880422
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Kupac fyi tried to split overrides up in `packagesWithNativeBuildInputs` and the `arrow-cpp` `otherOverrides = old: new:` code in `otherOverrides` section. didn't work, so i'm keeping it how it is.
> 
> i tried it here, and it worked: [Kupac@afcc24e](https://github.com/Kupac/nixpkgs/commit/afcc24e5032c8bffc7d27e985a4f5efa8b135e4c) but I don't know if it still works on darwin. Feel free to pull it in

great, it still builds on Darwin. Like the approach with the version you suggested.
