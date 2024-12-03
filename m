From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Tue, 03 Dec 2024 16:05:55 +0000
Message-ID: <356535.c2514976880@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2514976880
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the unfortunate part is the 24.11 update already broke this, and introducing a "-legacy" package means it's a manual fix for anyone running older generations of Intel hardware. If we'd caught this before 24.11, it at least could've been noted in release notes 😕

Eh, shit happens. We'll just simply backport the new legacy package. As long as we do that in the next few weeks, it's actually not a huge issue because 24.05 is still supported.

If this is only used for OpenCL, couldn't we just use Mesa's rusticl instead?
