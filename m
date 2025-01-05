From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 10:50:27 +0000
Message-ID: <371075.r2530870281@nixpkgs.nixlore.dev>
In-Reply-To: <371075@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#pullrequestreview-2530870281
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [X] module path fits the guidelines
- [x] module has the RFC-42 style `settings` and `configFile` options instead of an ad-hoc solution (see the [crab-hole module](https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/nixos/modules/services/networking/crab-hole.nix) for inspiration)
- [X] unprivileged user is used to run the service
- [x] options have appropriate types
- [X] options have defaults
- [x] options have examples
- [X] options have descriptions
- [X] no unneeded package is added to `environment.systemPackages`
- [X] `meta.maintainers` is set
- [x] a [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) entry for a module is present
- [x] module documentation is declared in `meta.doc`
- [x] examples from the module documentation are working
- [ ] module has a NixOS test (optional, but recommended)
- [ ] module NixOS tests succeed on ARCHITECTURE (if exists)
