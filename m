From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: backup all rsa_keys
Date: Sun, 16 Jun 2024 03:52:33 +0000
Message-ID: <318347.c2171034281@nixpkgs.nixlore.dev>
In-Reply-To: <318347@nixpkgs.nixlore.dev>
References: <318347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318347#issuecomment-2171034281
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you rebase to draw in the above PR and adjust the test accordingly? That would be awesome

Done. I've done some further refinements which should reduce unnecessary errors. I'm on the fence as to whether not having the script return code 0 if the data directory doesn't exist is the right thing or not. It doesn't fail the tests to not have it, but it does show up in red during testing and in the journald logs.
