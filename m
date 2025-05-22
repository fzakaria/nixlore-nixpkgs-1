From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp-cli: 0.0.1747483284-g8cf01d -> 0.0.1747886591-g90f24f
Date: Thu, 22 May 2025 13:47:10 +0000
Message-ID: <409716.rc2102613126@nixpkgs.nixlore.dev>
In-Reply-To: <409716.patch.597be6db591f@nixpkgs.nixlore.dev>
References: <409716@nixpkgs.nixlore.dev> <409716.patch.597be6db591f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409716#discussion_r2102613126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -72,7 +72,7 @@ buildNpmPackage rec {
>  
>    meta = {
>      description = "Amp is an AI coding agent, in research preview from Sourcegraph. This is the CLI for Amp.";

```suggestion
    description = "CLI for Amp, an AI coding agent in research preview from Sourcegraph";
```
In particular, it may not end in a period.
