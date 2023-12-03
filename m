From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] keycloak: 22.0.5 -> 23.0.0
Date: Sun, 03 Dec 2023 11:22:53 +0000
Message-ID: <271845.c1837449338@nixpkgs.nixlore.dev>
In-Reply-To: <271845@nixpkgs.nixlore.dev>
References: <271845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271845#issuecomment-1837449338
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://endoflife.date/keycloak
Keycloak version 22 is EOL since ~1 week.

I think this exception to backporting a major version is fine, because I would consider `keycloak` a
> Security critical applications

as mentioned in [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
