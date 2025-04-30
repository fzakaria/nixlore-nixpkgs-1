From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Wed, 30 Apr 2025 09:05:18 +0000
Message-ID: <356477.c2841306104@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2841306104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, I managed to see the warning after I manually copied the correct `/nix/store/*-source` directory to a certain place in my home directory, and asked `nix flake update` to point the nixpkgs input to that location... It would have been to nice to create a Git repo that can reproduce this, like they did in https://github.com/NixOS/nix/issues/12762 ... In the meantime, I think this is ready to go :)
