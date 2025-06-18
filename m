From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Wed, 18 Jun 2025 06:31:38 +0000
Message-ID: <413892.rc2153756402@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133796019@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133796019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2153756402
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix

> I guess computing a list in nix is too expensive

The file header literally says:

> Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).

I think you assume I meant to *eval* all tests for difference. I did not. Same approach, just based on changed files. The goal of this PR is clearly to run stuff in any of the CIs - and I think the location of the file is just wrong for that.
