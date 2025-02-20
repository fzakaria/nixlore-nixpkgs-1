From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Thu, 20 Feb 2025 10:49:49 +0000
Message-ID: <364362.c2671134195@nixpkgs.nixlore.dev>
In-Reply-To: <364362@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#issuecomment-2671134195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `eigen` update broke `eigenrand`  (tested a revert locally):
https://hydra.nixos.org/build/289517612/nixlog/3
/cc meta.maintainers: @nim65s
I noticed nothing about that upstream, though it's about an "unstable" version...

EDIT: note that this has reached nixpkgs master now.
