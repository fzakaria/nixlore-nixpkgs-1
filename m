From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/build-support/vm/default.nix: switch_root: can't execute '/nix/store/*-vm-run-stage2': Invalid argument
Date: Thu, 27 Mar 2025 10:36:34 +0000
Message-ID: <393677.c2757548264@nixpkgs.nixlore.dev>
In-Reply-To: <393677@nixpkgs.nixlore.dev>
References: <393677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393677#issuecomment-2757548264
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back through the history, it seems as though something has changed outside of nixpkgs for this failure to have come about: I [commented back in January](https://github.com/NixOS/nixpkgs/pull/375792#issuecomment-2607231433) about a build success after @Mic92's fix to disable seccomp, so perhaps something has changed in Github runners. Maybe I should raise this with Github instead? I'm not exactly sure how to put it across though, any guidance would be appreciated.
