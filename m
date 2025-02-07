From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: 1.1.3 -> 1.2.0
Date: Fri, 07 Feb 2025 16:16:14 +0000
Message-ID: <379866.rc1946795227@nixpkgs.nixlore.dev>
In-Reply-To: <379866.patch.fb4fe16cc7ac@nixpkgs.nixlore.dev>
References: <379866@nixpkgs.nixlore.dev> <379866.patch.fb4fe16cc7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379866#discussion_r1946795227
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -38,7 +38,6 @@ buildPythonPackage rec {
>      '';
>  
>    env = {
> -    BUILD_HTTPFS = 1;

This is now managed in a separate repository, and I couldn't figure out how to get it to build under this new paradigm, so I just opted to avoid building it. It can still be used, but it won't be available out of the box anymore.
