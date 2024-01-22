From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 11:32:30 +0000
Message-ID: <282034.rc1461731111@nixpkgs.nixlore.dev>
In-Reply-To: <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1461731111
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix

Note: in the same spirit, I tried splitting out libpmi2 in slurm https://github.com/NixOS/nixpkgs/pull/277349/commits/186e2242b07c6ef16bdd8512b6ff60762edf21ca (https://github.com/NixOS/nixpkgs/pull/277349/ but I'll probably cherry-pick, there's a lot of baggage in that PR)
