From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.altair: 5.4.1 -> 5.5.0, disable flaky tests
Date: Sun, 26 Jan 2025 10:00:25 +0000
Message-ID: <371464.rc1929708926@nixpkgs.nixlore.dev>
In-Reply-To: <371464.rc1929629776@nixpkgs.nixlore.dev>
References: <371464@nixpkgs.nixlore.dev> <371464.rc1929629776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371464#discussion_r1929708926
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "altair";
> -  version = "5.4.1";
> +  version = "5.5.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

By my understanding we keep these seemingly useless pythonOlder statements to benefit users who mix Python 3.8 (or older) from some pinned nixpkgs version, whilst still using (some) new packages.
