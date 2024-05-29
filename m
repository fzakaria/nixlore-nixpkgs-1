From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 09:45:25 +0000
Message-ID: <314440.c2136996085@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2136996085
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my module, I implemented a check to catch invalid configuration in `settings`. Any particular reason not to have this?

https://github.com/radicle-nix/radicle-nix/blob/9c1adbb7d85d12df6236e006c12ac089cb18341b/os/module/services/radicle.nix#L34-L48

Here with a more obviously useless key:

https://github.com/radicle-nix/radicle-nix/blob/9c1adbb7d85d12df6236e006c12ac089cb18341b/hm/module/programs/radicle.nix#L45-L59
