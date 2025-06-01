From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-tui: use finalAttrs
Date: Sun, 01 Jun 2025 16:02:19 +0000
Message-ID: <412892.rc2119279534@nixpkgs.nixlore.dev>
In-Reply-To: <412892.rc2119214830@nixpkgs.nixlore.dev>
References: <412892@nixpkgs.nixlore.dev> <412892.rc2119214830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412892#discussion_r2119279534
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
> @@ -43,9 +42,9 @@ buildGoModule rec {
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
>    passthru.tests.version = testers.testVersion {

Maybe the HOME variable is not needed for this program to output version anymore
