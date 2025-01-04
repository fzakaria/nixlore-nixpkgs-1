From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Sat, 04 Jan 2025 10:55:36 +0000
Message-ID: <370650.rc1903079568@nixpkgs.nixlore.dev>
In-Reply-To: <370650.rc1901980217@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev> <370650.rc1901980217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#discussion_r1903079568
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -78,15 +78,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> -  disabledTestPaths = [
> -    # QObject::connect: No such signal QPlatformNativeInterface::systemTrayWindowChanged(QScreen*)
> -    "tests/test_excludes.py"
> -    "tests/integration"
> -    "tests/unit"
> -  ];
> +  doCheck = false; # Temporarily disable tests

So it's no thte updated paths that are the issue?
Also, what errors specifically?
