From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 11:12:43 +0000
Message-ID: <315857.c2139325552@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857#issuecomment-2139325552
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixos/nix-team Why in the world is Nixpkgs even testing against Nix experimental commands? That's exactly how you make them unchangeable or annoy everyone with breakages.

Looking at [commit history](https://github.com/NixOS/nixpkgs/blame/a047bae9f3f9a0f3a00964f1b6bbfef61485880d/nixos/tests/misc.nix), this has been added before experimental features were a thing. I suggest removing that test and only adding it back when the command is stabilized.
