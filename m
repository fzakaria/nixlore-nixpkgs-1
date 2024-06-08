From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.52.1 -> 0.53.0
Date: Sat, 08 Jun 2024 00:14:24 +0000
Message-ID: <317873.c2155716194@nixpkgs.nixlore.dev>
In-Reply-To: <317873@nixpkgs.nixlore.dev>
References: <317873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317873#issuecomment-2155716194
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone have an idea what could cause building iterfzf to fail

https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=iterfzf

Just seems to be a flaky test, it is failing for both darwin platforms on hydra but it builds for me.

@ofborg build python3.pkgs.iterfzf
