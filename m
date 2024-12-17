From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.7.0 -> 0.7.1
Date: Tue, 17 Dec 2024 17:04:04 +0000
Message-ID: <365943.c2549053070@nixpkgs.nixlore.dev>
In-Reply-To: <365943@nixpkgs.nixlore.dev>
References: <365943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365943#issuecomment-2549053070
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done with `nix-shell maintainers/scripts/update.nix --argstr package nexusmods-app` after [fixing a bug](https://github.com/NixOS/nixpkgs/pull/365941).

Interesting, I just run `./pkgs/by-name/ne/nexusmods-app/update.bash` manually, so I never encountered that issue.

Looks like we've had a race condition as I also just opened a duplicate PR: #365942 :sob:
