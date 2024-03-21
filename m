From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Thu, 21 Mar 2024 15:45:22 +0000
Message-ID: <297749.c2012715703@nixpkgs.nixlore.dev>
In-Reply-To: <297749@nixpkgs.nixlore.dev>
References: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749#issuecomment-2012715703
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to NixOS/nixpkgs as the NixOS module system isn't part of Nix proper, but a library built on top of it (though some bits in here like the stack trace issue relate to Nix proper, but they are hard to act on).

I'm afraid that this will be a wontfix though, because laziness is a core design of the module system, so it's probably not possible to change something like that.
