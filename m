From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a string for versionCheckProgramArg where possible
Date: Sat, 05 Apr 2025 12:16:12 +0000
Message-ID: <396306.rc2029855005@nixpkgs.nixlore.dev>
In-Reply-To: <396306.r2744875196@nixpkgs.nixlore.dev>
References: <396306@nixpkgs.nixlore.dev> <396306.r2744875196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396306#discussion_r2029855005
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -81,7 +81,7 @@ buildPythonPackage rec {
>        "-k"
>        "'not TestHIPDevice'"
>      ]
> -    ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [ "-v" ];
> +    ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) "-v";

Might have been unintentional.
