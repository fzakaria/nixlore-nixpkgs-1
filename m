From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] build: upgrade exegol derivation to version "4.3.4"
Date: Tue, 02 Jul 2024 04:04:07 +0000
Message-ID: <323585.c2201851996@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585#issuecomment-2201851996
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

Per the commit conventions for nixpkgs, you'll want to rebase your changes here into just 3 commits and format the messages as follows:
1. `exegol: 4.3.1 -> 4.3.4`
2. `maintainers: add charB66`
3. `exegol: add charB66 as maintainer`

The first commit should only update the version of this package. The second commit should only add you to the `maintainers-list.nix` file. The third commit should only add you to the list of maintainers for this package.

My other suggestion would be to avoid the formatting changes to the maintainer files; those will likely be better received as their own pull requests that apply formatting to the whole files in question rather than as part of this pR.
