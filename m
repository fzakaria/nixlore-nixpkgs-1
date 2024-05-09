From: "sakuumomo" <sakuumomo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Thu, 09 May 2024 21:45:03 +0000
Message-ID: <309388.c2103465976@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2103465976
X-GitHub-Login: sakuumomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why wasn't this caught by ``bcachefsEncrypted``?
https://github.com/NixOS/nixpkgs/blob/42a5d29b6f94f3f12ca13295cc10ce91d0a21c35/nixos/tests/installer.nix#L1161-L1202
