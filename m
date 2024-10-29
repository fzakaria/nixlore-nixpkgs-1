From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 12:03:06 +0000
Message-ID: <351928.r2401583217@nixpkgs.nixlore.dev>
In-Reply-To: <351928@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#pullrequestreview-2401583217
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by cherry-picking this commit into nixos-unstable, several games work again. `gamemoderun` can also be correctly found from `systemPackages`.

:tada: This does fix https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2442917981 for me.
