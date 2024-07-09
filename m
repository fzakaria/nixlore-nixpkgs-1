From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd: Add static linking support
Date: Tue, 09 Jul 2024 22:19:20 +0000
Message-ID: <323608.rc1671306603@nixpkgs.nixlore.dev>
In-Reply-To: <323608.rc1660204660@nixpkgs.nixlore.dev>
References: <323608@nixpkgs.nixlore.dev> <323608.rc1660204660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323608#discussion_r1671306603
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix b/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
> @@ -11,6 +12,13 @@
>  mkDerivation {
>    noLibc = true;
>    path = "lib/csu";
> +  patches = [
> +    (fetchpatch {

Done
