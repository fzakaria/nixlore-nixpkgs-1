From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Tue, 20 May 2025 11:03:14 +0000
Message-ID: <384404.c2893926790@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2893926790
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Golbinex Thanks!

> Here's the package.nix I'm not sure if this can be added to nixpkgs since building this requires generating SSH private key which would be public.

Are you sure?

To me it looks like the public key can be passed in.
That's how it is done for the docker image:

https://github.com/NHAS/reverse_ssh?tab=readme-ov-file#tldr
