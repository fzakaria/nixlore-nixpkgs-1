From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Fri, 19 Jan 2024 15:26:39 +0000
Message-ID: <281128.rc1459199616@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1452771044@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1452771044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1459199616
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "namex";
> +  version = "0.0.7";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Because the github repo doesn't have any release. I will add a comment to mention that.
