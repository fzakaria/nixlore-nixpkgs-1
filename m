From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 17:44:48 +0000
Message-ID: <416719.c2972903535@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972903535
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also in a hypothetical future world have the ability to assign python or Haskell or the like labels with respect to the actual contents of the derivation rather than with respect to the path based location of the file, because this file will be coming out of Nix evaluation which knows all these details. So it’s not just maintainers, but also metadata similar to the way that Nixpkgs-vet extracts our information by way of an overlay.
