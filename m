From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: distant.dev
Date: Tue, 25 Jun 2024 21:55:30 +0000
Message-ID: <322458.c2190037411@nixpkgs.nixlore.dev>
In-Reply-To: <322458@nixpkgs.nixlore.dev>
References: <322458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322458#issuecomment-2190037411
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [Nixpkgs quick start guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), it requires that this program is ready for general use. The Github repo claims it is alpha-quality software. Unfortunately, Distant is not ready to be added to the Nixpkgs repository.

Despite that, I [submitted a PR](https://github.com/chipsenkbeil/distant/pull/245) upstream for a Nix flake. To install it to your user environment, run
```
nix profile install
```
in the base of the repository. I hope that helps.
