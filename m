From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `pkgs/top-level/impure.nix`
Date: Wed, 02 Oct 2024 10:35:35 +0000
Message-ID: <339635.c2388322468@nixpkgs.nixlore.dev>
In-Reply-To: <339635@nixpkgs.nixlore.dev>
References: <339635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339635#issuecomment-2388322468
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 we could have a different, arbitrarily cumbersome setup for development purposes, e.g. pointing the Nixpkgs development environment to `impure.nix`, and leave everyone else to have the simplest-looking thing to be the right thing.
