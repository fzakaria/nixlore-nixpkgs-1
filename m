From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: db.sqlite atomic protection?
Date: Fri, 13 Sep 2024 08:18:53 +0000
Message-ID: <341308.c2348326289@nixpkgs.nixlore.dev>
In-Reply-To: <341308@nixpkgs.nixlore.dev>
References: <341308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341308#issuecomment-2348326289
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt there is anything on `nixpkgs` side that can help with this.
`nix`, `nix-daemon` and `/nix/var/nix/db/db.sqlite` are handled by https://github.com/NixOS/nix, same as the issue you linked.
