From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Sun, 05 Jan 2025 17:54:41 +0000
Message-ID: <370693.c2571703564@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#issuecomment-2571703564
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure why you ran `nixpkgs-review` on this PR twice when I already commented here that I’ve been trying to `nixpkgs-review` these PRs myself so I can check for regressions and look at the logs to fix any that arise but it’s been impossible to get any builds through on the community builder because the CPUs have been overloaded by builds you’re running for days.
> 
> Please don’t use the community builders as a replacement ofborg to `nixpkgs-review` PRs en masse, they really don’t have the resources for it. The parallel jobs at least really must go down for anyone else to be able to use them for anything. We just had to reboot the builder because it was almost non‐responsive and I couldn’t test #371149 to unblock a `staging-next-24.11` cycle that’s due to merge today.
> 
> Anyway I’ll get back to these PRs once that’s done.

You are right. Sorry... Even lowering `--max-jobs` it was not good.
I won't do that again.
