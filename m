From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.6.0 -> 0.7.2
Date: Sun, 28 Apr 2024 00:45:56 +0000
Message-ID: <306648.c2081267944@nixpkgs.nixlore.dev>
In-Reply-To: <306648@nixpkgs.nixlore.dev>
References: <306648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306648#issuecomment-2081267944
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there is quite a extensive amount of tests :eyes:

https://gitlab.com/emilua/emilua/-/tree/emilua-0.7.x/test?ref_type=heads

EDIT: example: https://github.com/NixOS/nixpkgs/blob/a2acec635dd260d8bfeb7c178f17c75d70056ac5/pkgs/development/libraries/gjs/default.nix#L125

xvfb-run shouldn't be necessary and can be safely removed

Don't forget those `runHooks`.
