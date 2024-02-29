From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git clone` fails inside dockerTools.buildNixShellImage
Date: Thu, 29 Feb 2024 00:09:41 +0000
Message-ID: <290400.c1970142877@nixpkgs.nixlore.dev>
In-Reply-To: <290400@nixpkgs.nixlore.dev>
References: <290400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290400#issuecomment-1970142877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh good catch. Could you make a PR to also set `NIX_SSL_CERT_FILE` for `buildNixShellImage`?

Right below https://github.com/NixOS/nixpkgs/blob/34bab064075b1eab277f8323f25fc99c4043c7a3/pkgs/build-support/docker/default.nix#L1199-L1200
