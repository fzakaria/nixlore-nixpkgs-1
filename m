From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hikounomizu @ 1.0.1 on Darwin
Date: Thu, 03 Oct 2024 00:24:46 +0000
Message-ID: <343325.c2390255141@nixpkgs.nixlore.dev>
In-Reply-To: <343325@nixpkgs.nixlore.dev>
References: <343325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343325#issuecomment-2390255141
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it won't build in Darwin in any case (at least not in the sandbox) due to calling `inkscape` for icon conversion at build time. I tried running the build using 1.1.

It will likely work in a non-sandboxed Darwin setup.
