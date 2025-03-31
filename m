From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions: re-add nix_2_18
Date: Mon, 31 Mar 2025 20:52:32 +0000
Message-ID: <377844.c2767372268@nixpkgs.nixlore.dev>
In-Reply-To: <377844@nixpkgs.nixlore.dev>
References: <377844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377844#issuecomment-2767372268
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2.91.x is supported, 2.90.x is not but it will remain available for regression testing for the time being. We need to do a better job of publicizing what's supported; the level of support of releases other than main is generally regressions and security fixes only. We mostly do not backport bug fixes, instead preferring to do a new release. The state of 2.92 has made this all a lot more messy due to a nasty curl bug upstream that can cause random fetch failures, and thus the delays in getting 2.92 into nixpkgs.
> 
> Hopefully the release blocking stuff can be reduced and we can do more major releases. The goal of pkgs.lix is that we can upgrade it directly on stable because we don't regress people's use cases, which is why 2.92 has taken so long to get out.

Thank you for your work - when I made this issue, I was unable to run `nix flake update`, and hoped things could be resolved before 25.05. Unfortunately, that doesn't seem to be the case - but I've been using Lix ever since creating this issue, and its ability to just work as a drop-in replacement is something to be proud of.
