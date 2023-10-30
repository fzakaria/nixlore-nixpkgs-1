From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Use consistent naming and types
Date: Mon, 30 Oct 2023 19:45:06 +0000
Message-ID: <263718.c1785924542@nixpkgs.nixlore.dev>
In-Reply-To: <263718@nixpkgs.nixlore.dev>
References: <263718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263718#issuecomment-1785924542
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, please do not use `_last_try` instead of `_`. The point of naming the variable `_` in all functions where it is not used is telling "we have to define it to meet the interface but we don't use it so it doesn't get a name".

"We have to define it to meet the interface but we don't use it so it gets a name starting with `_`" seems just as valid, Starting the name with an underscore is a common practice to allow users to understand what's being passed, even if it's being ignored, which helps with future changes to the code. Of course, people have different preferences, so I guess this means we have one vote for `_` and one vote for `_last_try` so far.
