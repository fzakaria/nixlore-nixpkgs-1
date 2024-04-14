From: "dileep-kishore" <dileep-kishore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 22.10.6 -> 23.10.1
Date: Sun, 14 Apr 2024 00:58:06 +0000
Message-ID: <286701.c2053828848@nixpkgs.nixlore.dev>
In-Reply-To: <286701@nixpkgs.nixlore.dev>
References: <286701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286701#issuecomment-2053828848
X-GitHub-Login: dileep-kishore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am uncertain if this is the right place to mention this, but the [metadata for the nextflow package](https://search.nixos.org/packages?channel=unstable&show=nextflow&from=0&size=50&sort=relevance&type=packages&query=nextflow) is missing, and the source incorrectly points to the [builder template](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/build-support/trivial-builders/default.nix#L87) rather than the [proper file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/nextflow/default.nix).
