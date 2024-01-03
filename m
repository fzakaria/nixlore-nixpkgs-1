From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 23:59:34 +0000
Message-ID: <278373.rc1441122276@nixpkgs.nixlore.dev>
In-Reply-To: <278373.rc1440444437@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.rc1440444437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1441122276
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "keydet89";
> +    repo = "RegRipper3.0";
> +    rev = "cee174fb6f137b14c426e97d17945ddee0d31051";
> +    sha256 = "sha256-vejIRlcVjxQJpxJabJJcljODYr+lLJjYINVtAPObvkQ=";
> +  };
> +
> +  buildInputs = [ perl perlPackages.Parse-Win32Registry ];

I don't think a separate PR is required here, since `perlPackages.ParseWin32Registry` is a dependency for regripper.
