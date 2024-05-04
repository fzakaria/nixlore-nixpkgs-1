From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: init at 1.0.3
Date: Sat, 04 May 2024 10:31:12 +0000
Message-ID: <308567.rc1589955574@nixpkgs.nixlore.dev>
In-Reply-To: <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
References: <308567@nixpkgs.nixlore.dev> <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308567#discussion_r1589955574
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, darwin

```suggestion
, darwin
, stdenv
```

It may be necessary for reasons discussed above.
