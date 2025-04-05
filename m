From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a string for versionCheckProgramArg where possible
Date: Sat, 05 Apr 2025 12:59:04 +0000
Message-ID: <396306.rc2029863361@nixpkgs.nixlore.dev>
In-Reply-To: <396306.rc2029854820@nixpkgs.nixlore.dev>
References: <396306@nixpkgs.nixlore.dev> <396306.rc2029854820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396306#discussion_r2029863361
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrjob/default.nix b/pkgs/development/python-modules/mrjob/default.nix
> @@ -73,7 +73,7 @@ buildPythonPackage rec {
>      warcio
>    ] ++ lib.flatten (builtins.attrValues optional-dependencies);
>  
> -  unittestFlagsArray = [ "-v" ];
> +  unittestFlagsArray = "-v";

@GaetanLepage might want to mark this as resolved too.
