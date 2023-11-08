From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: adopt and refactor
Date: Wed, 08 Nov 2023 20:55:04 +0000
Message-ID: <266279.c1802660377@nixpkgs.nixlore.dev>
In-Reply-To: <266279@nixpkgs.nixlore.dev>
References: <266279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266279#issuecomment-1802660377
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the move to by-name does not need to be done manually. For trivial cases like this, it will happen automatically soon

Since I am adopting and modifying the expression, I am adjusting this to the new standard.

> 
> I don't see the point of using finalAttrs here. The version is not part of the drv's interface and cannot independently be changed; you'd always have to touch src aswell.

I do not like `rec`. This is the point.

The subpar interface for overriding is another matter.
