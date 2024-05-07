From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 22.10.6 -> 23.10.1
Date: Tue, 07 May 2024 17:07:21 +0000
Message-ID: <286701.r2043749417@nixpkgs.nixlore.dev>
In-Reply-To: <286701@nixpkgs.nixlore.dev>
References: <286701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286701#pullrequestreview-2043749417
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am uncertain if this is the right place to mention this, but the [metadata for the nextflow package](https://search.nixos.org/packages?channel=unstable&show=nextflow&from=0&size=50&sort=relevance&type=packages&query=nextflow) is missing, and the source incorrectly points to the [builder template](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/build-support/trivial-builders/default.nix?rgh-link-date=2024-04-14T00%3A58%3A06Z#L87) rather than the [proper file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/nextflow/default.nix?rgh-link-date=2024-04-14T00%3A58%3A06Z).

To fix this issue, you'd have to `inherit meta;` inside the arguments to `buildFhsEnv`. Other then that, looks good.
