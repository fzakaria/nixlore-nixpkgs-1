From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting "local_lock" on NFS mounts doesn't work
Date: Sat, 24 Feb 2024 13:26:19 +0000
Message-ID: <290332.c1962363893@nixpkgs.nixlore.dev>
In-Reply-To: <290332@nixpkgs.nixlore.dev>
References: <290332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290332#issuecomment-1962363893
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit surprised to hear that because the logic is pretty straight forward in that module I seem to recall.

https://github.com/NixOS/nixpkgs/blob/c5101e457206dd437330d283d6626944e28794b3/nixos/modules/tasks/filesystems.nix#L196

I guess someone will have to dig a bit. Are you interested in resolving this?
