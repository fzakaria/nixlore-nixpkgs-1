From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Sat, 16 Mar 2024 22:14:17 +0000
Message-ID: <294469.c2002156177@nixpkgs.nixlore.dev>
In-Reply-To: <294469@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#issuecomment-2002156177
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

none of this is killer so felt iffy for review buuut
`mdDoc` is pointless and will be removed tree wide eventually anyway.
restart always may be better as unless stopped?
and personal preference not everyone seems to agree with, another `inherit` for `(lib.types) foo bar` would be nicer than the using `with` at all
also why not add yourself as a maintainer?
