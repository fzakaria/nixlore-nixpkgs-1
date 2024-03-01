From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: init at 0.31.0
Date: Fri, 01 Mar 2024 20:07:42 +0000
Message-ID: <292645.rc1509478612@nixpkgs.nixlore.dev>
In-Reply-To: <292645.patch.161bec729615@nixpkgs.nixlore.dev>
References: <292645@nixpkgs.nixlore.dev> <292645.patch.161bec729615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292645#discussion_r1509478612
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, stdenv
> +, cacert
> +, nixosTests
> +, rustPlatform
> +, fetchFromGitHub
> +, Security
> +,

```suggestion
```
