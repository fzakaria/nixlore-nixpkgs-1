From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sat, 10 Feb 2024 07:04:23 +0000
Message-ID: <287593.rc1484995576@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1484888201@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1484888201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1484995576
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    dontInstall = true;
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-IOrW26Nq+9PYWlzUSpPBfkv3jzs5VlfF0JVFaUCDMmw=";
> +  };

The latter.



> Neither of these claim to be reproducible build tools (I don't think), but I believe that `buildNpmPackage` or `mkYarnPackage` would execute those commands in the same way.

Yes but those aren't used in FODs.
