From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxguitar: 1.5.5 -> 1.6.3
Date: Fri, 26 Jul 2024 16:27:10 +0000
Message-ID: <329133.c2253097724@nixpkgs.nixlore.dev>
In-Reply-To: <329133@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133#issuecomment-2253097724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tuxguitar builds fine, but the binary doesn't run correctly.
> When I run `./bin/tuxguitar`, tuxguitar splash screen doesn't open.

I've opted into using the objects from the release tarball. Our swt is severely out of date and still wants gtk2 but upstream uses not the newest version either. Now also autoPatchelfHook finds all libraries we need to run it.
