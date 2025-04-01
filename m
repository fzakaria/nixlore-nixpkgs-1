From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 20:55:21 +0000
Message-ID: <394954.rc2023665125@nixpkgs.nixlore.dev>
In-Reply-To: <394954.patch.dda8c5c4593a@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.patch.dda8c5c4593a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2023665125
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -114,6 +115,7 @@ buildPythonPackage rec {
>    };
>  
>    meta = {
> +    broken = pythonAtLeast "3.13";

Can you add a comment to explain why it is broken?
Should it be marked as `broken` or `disabled`? (i.e., is it intentional or not from upstream?)
