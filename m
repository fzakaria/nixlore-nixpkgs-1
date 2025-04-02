From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Wed, 02 Apr 2025 06:27:22 +0000
Message-ID: <394954.rc2024149421@nixpkgs.nixlore.dev>
In-Reply-To: <394954.rc2023665125@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.rc2023665125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2024149421
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -114,6 +115,7 @@ buildPythonPackage rec {
>    };
>  
>    meta = {
> +    broken = pythonAtLeast "3.13";

It's currently broken for Python 3.13, I guess it is a deprecation in the Cassandra-driver that needs a bit of work.
