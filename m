From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: conflicting types for appKeyFile
Date: Sun, 21 Apr 2024 01:54:45 +0000
Message-ID: <305566.c2067849648@nixpkgs.nixlore.dev>
In-Reply-To: <305566@nixpkgs.nixlore.dev>
References: <305566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305566#issuecomment-2067849648
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/754a00b38a44e774dba3518ced7efbf51a8970ba/nixos/modules/services/web-apps/bookstack.nix#L51 in particular here is it where it forces that's a path
