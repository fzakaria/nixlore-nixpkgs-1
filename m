From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alire` tool fails to build on aarch64-darwin
Date: Tue, 06 Aug 2024 21:50:09 +0000
Message-ID: <332550.c2272211654@nixpkgs.nixlore.dev>
In-Reply-To: <332550@nixpkgs.nixlore.dev>
References: <332550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332550#issuecomment-2272211654
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi - I don't have any access to anything running Darwin right now, and I hadn't intended to support this package on that platform. I'm also not sure what the general state of the Ada toolchain is on Apple devices, but you should be able to install Alire without Nix via the website. Do let me know if that isn't the case.

Some time tomorrow, I'll update meta.platforms to keep search.nixos.org from erroneously showing that it's supported on Darwin. Thanks for opening this!
