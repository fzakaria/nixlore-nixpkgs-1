From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: Add warning when masking pkgs
Date: Sat, 01 Feb 2025 17:28:16 +0000
Message-ID: <349453.c2629037730@nixpkgs.nixlore.dev>
In-Reply-To: <349453@nixpkgs.nixlore.dev>
References: <349453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349453#issuecomment-2629037730
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 If I'm taking this warning correctly, after I import readOnlyPkgs and set `nixpkgs.pkgs`, I no longer need specialArgs.pkgs and pkgs argument can still be able to pass to all modules without setting specialArgs.pkgs?
