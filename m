From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbsd: Add static linking support
Date: Sun, 30 Jun 2024 15:43:54 +0000
Message-ID: <323608.rc1660204673@nixpkgs.nixlore.dev>
In-Reply-To: <323608.patch.676df1cf2d5b@nixpkgs.nixlore.dev>
References: <323608@nixpkgs.nixlore.dev> <323608.patch.676df1cf2d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323608#discussion_r1660204673
X-GitHub-Login: AndersonTorres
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
> +      url = "https://marc.info/?l=openbsd-tech&m=171972639411562&q=raw";
> +      sha256 = "sha256-ZMegMq/A/SeFp8fofIyF0AA0IUo/11ZgKxg/UNT4z3E=";

```suggestion
      hash = "sha256-ZMegMq/A/SeFp8fofIyF0AA0IUo/11ZgKxg/UNT4z3E=";
```
