From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 09:11:35 +0000
Message-ID: <395689.rc2026549921@nixpkgs.nixlore.dev>
In-Reply-To: <395689.patch.d45431efa78e@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev> <395689.patch.d45431efa78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#discussion_r2026549921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -48,10 +51,14 @@ stdenv.mkDerivation rec {
>      autogen
>      autoconf
>      automake
> +    git

```suggestion
    gitMinimal
```
We probably don't need ssh support here, so we can reduce dependencies
