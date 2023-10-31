From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/image: fix documentation build
Date: Tue, 31 Oct 2023 00:28:36 +0000
Message-ID: <264475.c1786250596@nixpkgs.nixlore.dev>
In-Reply-To: <264475@nixpkgs.nixlore.dev>
References: <264475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264475#issuecomment-1786250596
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can include the module's docs by including it in `documentation.nixos.extraModules`. See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix#L1533

I'll open a PR after this one is merged.
