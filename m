From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Fri, 18 Oct 2024 10:09:01 +0000
Message-ID: <348868.c2422075841@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2422075841
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `if prevAttrs ? cmakeFlags then prevAttrs.cmakeFlags else []`

By the way, you can write this more simply as `prevAttrs.cmakeFlags or []`
https://nix.dev/manual/nix/2.18/language/operators#attribute-selection

But yeah I agree that fixing `libogg` itself is the way to move forward
