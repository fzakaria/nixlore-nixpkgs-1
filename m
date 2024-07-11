From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kup: init at 0.10.0
Date: Thu, 11 Jul 2024 00:47:23 +0000
Message-ID: <326205.r2170665282@nixpkgs.nixlore.dev>
In-Reply-To: <326205@nixpkgs.nixlore.dev>
References: <326205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326205#pullrequestreview-2170665282
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good from what I could tell:

Result of `nixpkgs-review pr 326205` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools

Running `kcmshell6 kup` brought up the configuration dialog just fine from the nixpkgs-review nix-shell, did not setup a backup but saw no errors in instantiating.

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
