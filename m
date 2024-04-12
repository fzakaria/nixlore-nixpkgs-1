From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-dnssec-exporter: init
Date: Fri, 12 Apr 2024 13:47:20 +0000
Message-ID: <302375.c2051797421@nixpkgs.nixlore.dev>
In-Reply-To: <302375@nixpkgs.nixlore.dev>
References: <302375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302375#issuecomment-2051797421
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what can I interpret the zero as?

The versioning comes from [the contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming):
> Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
> 
> - If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.

Since the project has no previous tagged releases, we go with `0` here as the version.
