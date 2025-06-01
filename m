From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-tui: use finalAttrs
Date: Sun, 01 Jun 2025 15:59:22 +0000
Message-ID: <412892.rc2119277995@nixpkgs.nixlore.dev>
In-Reply-To: <412892.rc2119214830@nixpkgs.nixlore.dev>
References: <412892@nixpkgs.nixlore.dev> <412892.rc2119214830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412892#discussion_r2119277995
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
> @@ -43,9 +42,9 @@ buildGoModule rec {
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
>    passthru.tests.version = testers.testVersion {

I thought the same first, but I tried it out of curiosity and it worked. It seems, the `HOME` restriction is not valid anymore.
