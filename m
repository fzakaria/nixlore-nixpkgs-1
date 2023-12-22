From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang docs: remove "-s" and "-w" from the ldflags example
Date: Fri, 22 Dec 2023 22:07:47 +0000
Message-ID: <274503.c1868099034@nixpkgs.nixlore.dev>
In-Reply-To: <274503@nixpkgs.nixlore.dev>
References: <274503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274503#issuecomment-1868099034
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's needed then I feel that it should belong within `buildGoModule` as opposed to being specified per-package and in the documentation.

I don't disagree but the last time that I looked at this I found it wasn't quite as simple as I'd had hoped it would be: https://github.com/NixOS/nixpkgs/issues/177698.

I don't really care if these flags are included in the docs or not but at the moment I'm against removing these flags from packages and trying to enforce not adding them. I think it is likely that people will care more about binary size then they will about dontfixup/dontstrip not working.
