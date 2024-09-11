From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 11 Sep 2024 18:10:01 +0000
Message-ID: <331150.c2344356179@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2344356179
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that even when installing the package persistently (e.g. using `nix-env` or adding it to a nixos configuration), we still can't launch it from the desktop entry.

No logs are produced either.

Running it from a terminal works as expected.

I haven't had chance to look into this properly, and based on https://github.com/NixOS/nixpkgs/issues/318567 this may not be a new issue. I wonder if anyone has any ideas though?
