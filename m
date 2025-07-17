From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] releaseTools, vmTools: remove old builders
Date: Thu, 17 Jul 2025 23:13:20 +0000
Message-ID: <423355.rc2214472631@nixpkgs.nixlore.dev>
In-Reply-To: <423355.patch.136ec9668bf8@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev> <423355.patch.136ec9668bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355#discussion_r2214472631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
> @@ -37,26 +42,6 @@ rec {
> [...]
> -  mvnBuild =
> -    args:
> -    import ./maven-build.nix (
> -      {
> -        inherit lib stdenv;
> -      }
> -      // args
> -    );

Are these broken, or is this just on a principle of “nothing is using them and it seems like nobody cares”? (I don’t mind dropping them, to be clear.)
