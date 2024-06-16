From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: make 3.3 the default
Date: Sun, 16 Jun 2024 12:24:12 +0000
Message-ID: <319558.c2171499353@nixpkgs.nixlore.dev>
In-Reply-To: <319558@nixpkgs.nixlore.dev>
References: <319558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319558#issuecomment-2171499353
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested a couple of applications that depend on ruby on this branch:

* nix-top: compiles and runs
* vim-full: compiles and runs (but didn't test any ruby-specific functionality)
