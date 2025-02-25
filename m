From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 04:54:32 +0000
Message-ID: <384099.c2680509372@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2680509372
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At a minimum, `nix` should be Nix, and the alias/metapackage should instead get the fresh new name.

I don't believe anyone was suggesting anything but this. The idea is to simply make it clear which packages require access to the internal API of (deep breath) the package manager / build tool created in 2003 by Eelco Dolstra.
