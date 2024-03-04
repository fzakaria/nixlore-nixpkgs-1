From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to use nodejs_16 because it is EOL
Date: Mon, 04 Mar 2024 16:00:48 +0000
Message-ID: <293172.c1976916609@nixpkgs.nixlore.dev>
In-Reply-To: <293172@nixpkgs.nixlore.dev>
References: <293172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293172#issuecomment-1976916609
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Allow forcing the use of EOL packages, or maybe officially state that this is not supported

If you run: `nix-shell -p nodejs-16_x`, you'll get all the instructions on how to do this.

> mark the package as broken.

This has been marked as broken: https://github.com/NixOS/nixpkgs/blob/047bc33866bf7004d0ce9ed0af78dab5ceddaab0/pkgs/top-level/aliases.nix#L791
