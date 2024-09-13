From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Fri, 13 Sep 2024 09:02:47 +0000
Message-ID: <341532.c2348422713@nixpkgs.nixlore.dev>
In-Reply-To: <341532@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532#issuecomment-2348422713
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rollf Related to https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1758461967 - feel free to use this in your other PR if you think it makes sense. Currently testing the build with `nix build .#pkgsCross.aarch64-multiplatform.nf-test -L` with a similar fix implemented for `nextflow` itself.
