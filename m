From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Mon, 01 Jan 2024 21:27:41 +0000
Message-ID: <278142.rc1439086926@nixpkgs.nixlore.dev>
In-Reply-To: <278142.r1799867423@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.r1799867423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439086926
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlelf/default.nix b/pkgs/development/tools/sqlelf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, stdenv
> +, buildPythonPackage
> +, fetchPypi
> +
> +# build-system
> +, setuptools-scm
> +
> +# dependencies

```suggestion
```

Same.
