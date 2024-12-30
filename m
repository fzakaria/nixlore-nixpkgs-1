From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pulumi
Date: Mon, 30 Dec 2024 22:39:32 +0000
Message-ID: <351955.c2565978540@nixpkgs.nixlore.dev>
In-Reply-To: <351955@nixpkgs.nixlore.dev>
References: <351955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351955#issuecomment-2565978540
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

better would be a nixpkgs manual entry.

pulumi-bin usually takes the upstream binaries and patch them, as opposed to building from source (pulumi). 
Then you need the host provider (node), and pulumi usually tries to install plugins by itself (and collects the versions from the pulumi state). Even though I would like to see a fully reproducible pulumi nix stuff, it would need someone really motivated to work around the oddities of pulumi (especially as it is regularly updated).
