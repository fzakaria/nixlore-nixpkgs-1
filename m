From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: rename bin
Date: Sun, 12 May 2024 16:14:14 +0000
Message-ID: <309570.c2106303427@nixpkgs.nixlore.dev>
In-Reply-To: <309570@nixpkgs.nixlore.dev>
References: <309570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309570#issuecomment-2106303427
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I `mv spicetify-cli spicetify` and then symlink the other way around?

Yeah that makes the most sense to me

> I wish we could set -o spicetify to the ldflags but that does not work at all for some reason...

turn out it's a upstream thing, buildGoModule uses `go install` which is *less flexible* than go build.
