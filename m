From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Wed, 30 Apr 2025 08:45:17 +0000
Message-ID: <356477.c2841255808@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2841255808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The third line is required for reproducing the warning. I don't know why.

Really? Deleting the `.git` directory? And it didn't work for you without it? Also, what is the difference between `nix flake update --override-input nixpkgs /tmp/nixpkgs` after your `git clone`, v.s `nix flake update --override-input nixpkgs github:musjj/nixpkgs/extra-locales`?
