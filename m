From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Wed, 27 Nov 2024 02:50:48 +0000
Message-ID: <330567.c2502574410@nixpkgs.nixlore.dev>
In-Reply-To: <330567@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#issuecomment-2502574410
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the PR. @infinisil how can I verify that attributes under `pkgsLLVM` are being evaluated? I see in the attrpaths JSON that `["pkgsLLVM", "stdenv"]` is mentioned.
