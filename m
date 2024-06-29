From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 29 Jun 2024 05:49:34 +0000
Message-ID: <262124.rc1659609416@nixpkgs.nixlore.dev>
In-Reply-To: <262124.patch.ce685a84225f@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.patch.ce685a84225f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1659609416
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -17,9 +17,6 @@ buildNodejs {
>      ./bypass-darwin-xcrun-node16.patch
>      ./node-npm-build-npm-package-logic.patch
>      ./use-correct-env-in-tests.patch
> -    (fetchpatch2 {
> -      url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";

https://github.com/nodejs/node/commit/33242ff042200f653568a496518f9b78124ec2da is in 22.3.0
