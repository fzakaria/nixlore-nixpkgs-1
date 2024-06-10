From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: backup all rsa_keys
Date: Mon, 10 Jun 2024 05:08:21 +0000
Message-ID: <318347.c2157279679@nixpkgs.nixlore.dev>
In-Reply-To: <318347@nixpkgs.nixlore.dev>
References: <318347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318347#issuecomment-2157279679
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we backup `sends` and `config.json`?

We probably should, but note that config.json is only there if the user has changed settings via the admin page (I think, may get created in other ways, but it won't be in every install). We should probably do a command that copies everything in data except the sqlite files. I can take a look at making that work tomorrow.
