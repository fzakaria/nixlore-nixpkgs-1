From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rising: patch for python 3.12
Date: Tue, 03 Sep 2024 11:34:36 +0000
Message-ID: <339178.rc1741900940@nixpkgs.nixlore.dev>
In-Reply-To: <339178.rc1741898606@nixpkgs.nixlore.dev>
References: <339178@nixpkgs.nixlore.dev> <339178.rc1741898606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339178#discussion_r1741900940
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rising/default.nix b/pkgs/development/python-modules/rising/default.nix
> @@ -60,5 +73,7 @@ buildPythonPackage rec {
>      homepage = "https://rising.rtfd.io";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ bcdarwin ];
> +    # AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
> +    # broken = pythonAtLeast "3.12";

Nope, I forgot to remove it.
Now it is gone.
