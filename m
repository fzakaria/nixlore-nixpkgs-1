From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix build
Date: Wed, 07 Feb 2024 20:48:06 +0000
Message-ID: <286828.rc1482072598@nixpkgs.nixlore.dev>
In-Reply-To: <286828.patch.618c163729f1@nixpkgs.nixlore.dev>
References: <286828@nixpkgs.nixlore.dev> <286828.patch.618c163729f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286828#discussion_r1482072598
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
> @@ -332,5 +332,9 @@ buildPythonPackage rec {
>      homepage = "https://airflow.apache.org/";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ bhipple gbpdt ingenieroariel ];
> +    knownVulnerabilities = [
> +      "CVE-2023-50943"
> +      " CVE-2023-50944"

Typo
