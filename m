From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 20:25:28 +0000
Message-ID: <330471.c2254246016@nixpkgs.nixlore.dev>
In-Reply-To: <330471@nixpkgs.nixlore.dev>
References: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471#issuecomment-2254246016
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically this is a limitation when we don't use `__structuredAttrs`

i don't understand how `__structuredAttrs` would matter at all here
maybe when using `wrapGAppsHook` or similar, but not when using raw `wrapProgram` in the `postInstall`
