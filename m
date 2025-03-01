From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 01 Mar 2025 15:35:11 +0000
Message-ID: <385143.c2692286252@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2692286252
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelatedly: I'm considering adding a flag to add `--max-jons 0` to the nix-build call, so that it fails immediately if the substituter fails. This might help avoid my rpi taking 3-4 hours every night to attempt rebuilding hass when it's broken. The default would still be to attempt a local build first.
