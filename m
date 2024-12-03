From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: fix build
Date: Tue, 03 Dec 2024 05:19:21 +0000
Message-ID: <359865.rc1867070031@nixpkgs.nixlore.dev>
In-Reply-To: <359865.patch.a29b36945dad@nixpkgs.nixlore.dev>
References: <359865@nixpkgs.nixlore.dev> <359865.patch.a29b36945dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359865#discussion_r1867070031
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -23,6 +23,10 @@ mkDerivation rec {
>      sha256 = "sha256-XA9Ay9kJApY+bDeOf0iPv+BWYFuTmIuqsLEPgRTCZCE=";
>    };
>  
> +  patches = [
> +    ./fix-configure.patch

```suggestion
    # Fix: chmod in the Makefile fails randomly
    # Move it to preFixup instead
    ./fix-configure.patch
```
