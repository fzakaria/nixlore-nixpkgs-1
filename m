From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildfly: init 24.0.1
Date: Tue, 11 Feb 2025 18:35:09 +0000
Message-ID: <380385.r2609623928@nixpkgs.nixlore.dev>
In-Reply-To: <380385@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385#pullrequestreview-2609623928
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Review points

- [ ] commits messages follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [X] module path fits the guidelines
- [ ] module has the [RFC-42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) style `settings` and `configFile` options instead of an ad-hoc solution
- [X] unprivileged user is used to run the service
- [x] options have appropriate types
- [X] options have defaults
- [ ] options have examples
- [X] options have descriptions
- [X] no unneeded package is added to `environment.systemPackages`
- [ ] `meta.maintainers` is set
- [ ] a [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) entry for a module is present
- [ ] module documentation is declared in `meta.doc`
- [ ] examples from the module documentation are working
- [ ] module has a NixOS test
- [ ] module NixOS tests succeed on ARCHITECTURE
