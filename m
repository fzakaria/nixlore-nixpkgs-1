From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: disable checks for forked libgit2 dep, fix broken build
Date: Wed, 07 Feb 2024 12:39:01 +0000
Message-ID: <286983.c1931962914@nixpkgs.nixlore.dev>
In-Reply-To: <286983@nixpkgs.nixlore.dev>
References: <286983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286983#issuecomment-1931962914
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have decided to target `master` instead of `staging-next` to minimize distractions in the staging workflow, as this only fixes a single broken package there.

I did test the patch on top of staging-next (72005706ce62c9ca978f7a5d90d7bfc61116af95) and it does seem to fix the [current breakage](https://hydra.nixos.org/job/nixpkgs/staging-next/gitstatus.x86_64-linux) of gitstatus.
