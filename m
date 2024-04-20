From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: split release-checks into a separate job
Date: Sat, 20 Apr 2024 20:35:04 +0000
Message-ID: <304730.c2067775560@nixpkgs.nixlore.dev>
In-Reply-To: <304730@nixpkgs.nixlore.dev>
References: <304730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304730#issuecomment-2067775560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails the eval of nixos-unstable-small

```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixpkgs.release-checks: does not exist
 at /nix/store/fncb6n480apg2y1jdzf94ivlw9dd88nr-hydra-perl-deps/lib/perl5/site_perl/5.38.2/Catalyst/Model/DBIC/Schema.pm line 526
```
