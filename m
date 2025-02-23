From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kunkun
Date: Sun, 23 Feb 2025 14:59:07 +0000
Message-ID: <384482.c2676910103@nixpkgs.nixlore.dev>
In-Reply-To: <384482@nixpkgs.nixlore.dev>
References: <384482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384482#issuecomment-2676910103
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at that yesterday but was not able to get that fork to build. 

I also tried building from source instead of from the appimage, which is basically just what `nix-init` generated, but it did not build.

This issue seems related to the EGL problem: https://github.com/kunkunsh/kunkun/issues/107

This too is relevant: https://github.com/kunkunsh/kunkun/issues/120#issuecomment-2661057317
