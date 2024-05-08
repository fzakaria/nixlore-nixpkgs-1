From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Wed, 08 May 2024 18:38:48 +0000
Message-ID: <303745.c2101201947@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2101201947
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for stalling this so long.
I changed the wayland test to use cage, because I didn't want to build miriway (which apparently is not in the binary cache even tho I always rebase my PRs to `nixos-unstable` instead of `master`).
