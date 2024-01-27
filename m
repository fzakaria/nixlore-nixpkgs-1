From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Sat, 27 Jan 2024 05:17:06 +0000
Message-ID: <264621.c1913002187@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1913002187
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaHoni writing a module for NixOS is always the better way of doing things with NixOS. But this PR just adds a package, which is fine on its own and should simply be merged if reviewers approve.

IIRC, the last state of discussion at the docs team on NixOS modules was: infrastructure for cross-referencing is nonexistent, but still put documentation into the module itself if possible. In this case I can imagine listing which packages are relevant in the `hardware.opengl` module.

We're still lacking maintainers for NixOS documentation, and someone needs to invest some brainpower and elbow grease into establishing practically viable structure and building automation. The (soon new) Wiki is still supposed to be dumping ground, not the single source of truth.
