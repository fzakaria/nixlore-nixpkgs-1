From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.env-canada: 0.8.0 -> 0.10.1
Date: Sun, 20 Apr 2025 15:09:45 +0000
Message-ID: <399126.rc2051744781@nixpkgs.nixlore.dev>
In-Reply-To: <399126.patch.e3e8b45fef11@nixpkgs.nixlore.dev>
References: <399126@nixpkgs.nixlore.dev> <399126.patch.e3e8b45fef11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399126#discussion_r2051744781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
> @@ -18,15 +18,15 @@
> [...]
> +  disabled = pythonOlder "3.11";
>  
>    src = fetchFromGitHub {
>      owner = "michaeldavie";
>      repo = "env_canada";
> -    tag = "v${version}";
> +    tag = version;
>      hash = "sha256-4PztYdQmMH2n3dlV8arJ2UFGp08nkIK80L460UdNhV8=";

missing hash change

https://github.com/NixOS/nixpkgs/pull/400270/commits/aa1a4e039cebf41040847a5dd0351f5dda1366e8
