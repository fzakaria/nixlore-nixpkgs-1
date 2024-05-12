From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: rename bin
Date: Sun, 12 May 2024 13:59:31 +0000
Message-ID: <309570.c2106256170@nixpkgs.nixlore.dev>
In-Reply-To: <309570@nixpkgs.nixlore.dev>
References: <309570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309570#issuecomment-2106256170
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would fix this upstream

I wish we could set `-o spicetify` to the `ldflags` but that does not work at all for some reason...

if `spicetify` is only a symlink don't set `meta.mainProgram` to it

just `mv spicetify-cli spicetify` would be ok with me
