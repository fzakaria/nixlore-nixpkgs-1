From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Wed, 22 Nov 2023 07:34:28 +0000
Message-ID: <269005.r1743730398@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#pullrequestreview-1743730398
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The scripts also depend on coreutils to be in `$PATH`, so it's probably best to [resholve](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md) it.
