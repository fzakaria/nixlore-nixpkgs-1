From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/umurmur: init
Date: Fri, 07 Mar 2025 09:32:08 +0000
Message-ID: <387580.r2666717228@nixpkgs.nixlore.dev>
In-Reply-To: <387580@nixpkgs.nixlore.dev>
References: <387580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387580#pullrequestreview-2666717228
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [X] commits messages follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [X] module path fits the guidelines
- [x] module has the RFC-42 style `settings` and `configFile` options instead of an ad-hoc solution
- [X] unprivileged user is used to run the service
- [x] options have appropriate types
- [X] options have defaults
- [ ] options have examples
- [X] options have descriptions
- [X] no unneeded package is added to `environment.systemPackages`
- [X] `meta.maintainers` is set
- [x] a [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) entry for a module is present
- [x] module documentation is declared in `meta.doc`
- [x] examples from the module documentation are working
- [X] module has a NixOS test
- [X] module NixOS tests succeed on x86_64-linux

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
