From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantata: 2.5.0 -> 3.2.0
Date: Sat, 08 Jun 2024 02:17:11 +0000
Message-ID: <317834.c2155760904@nixpkgs.nixlore.dev>
In-Reply-To: <317834@nixpkgs.nixlore.dev>
References: <317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317834#issuecomment-2155760904
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package naming sanitizer is [complaining](https://github.com/NixOS/nixpkgs/actions/runs/9425290912/job/25966774857) about adding pkgs/development/libraries/taglib/2.x.nix to pkgs/top-level/all-packages.nix due to the new pkgs/by-name hierarchy despite the [migration guideline](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#manual-migration-guidelines) saying to "Please hold off migrating your maintained packages to this directory"...

Feedback?

p.s. I'm following libpeas' example for multiple versions since it seems mostly compatible with the pkgs/by-name naming conventions.
