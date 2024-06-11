From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: remove
Date: Tue, 11 Jun 2024 06:54:17 +0000
Message-ID: <318607.c2159933885@nixpkgs.nixlore.dev>
In-Reply-To: <318607@nixpkgs.nixlore.dev>
References: <318607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318607#issuecomment-2159933885
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still depend on dep2nix for any of our packages? If worst comes to worse, we can still give downstream packages some hints on how to use dep2nix from older nixos releases.

We don't. And yes, this sounds like a good backup plan. But with the deprecation of Go packages in nixpkgs, this is obsolete anyway.
