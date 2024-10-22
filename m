From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: give advice on how to retain source tarball
Date: Tue, 22 Oct 2024 13:20:51 +0000
Message-ID: <350475.c2429271992@nixpkgs.nixlore.dev>
In-Reply-To: <350475@nixpkgs.nixlore.dev>
References: <350475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350475#issuecomment-2429271992
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably want to set keep-outputs/keep-derivations for nix instead.

I can't target that at a specific package, right? I think the case for using it for factorio in particular is unusually strong, since if you can't get the credentials working it has to be download manually.
