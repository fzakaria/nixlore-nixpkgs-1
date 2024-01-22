From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synology-drive-client: invalid username/password or insufficient user privilege
Date: Mon, 22 Jan 2024 21:23:56 +0000
Message-ID: <282311.c1904843535@nixpkgs.nixlore.dev>
In-Reply-To: <282311@nixpkgs.nixlore.dev>
References: <282311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282311#issuecomment-1904843535
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhh, weird. I don't have any issues. I am unfortunately a bit busy right now, but I'll try to update the package in the next few weeks to version 3.4.0_15724-1. Maybe this fixes your issue.
You can try to update it yourself using something like https://github.com/Mic92/nix-update/ on a local clone of nixpkgs. Or https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix should also work fine.
