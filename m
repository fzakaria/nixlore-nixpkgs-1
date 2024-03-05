From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepgram-sdk: init at 3.1.7
Date: Tue, 05 Mar 2024 10:06:46 +0000
Message-ID: <293287.rc1512556965@nixpkgs.nixlore.dev>
In-Reply-To: <293287.patch.879edfb25158@nixpkgs.nixlore.dev>
References: <293287@nixpkgs.nixlore.dev> <293287.patch.879edfb25158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293287#discussion_r1512556965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepgram-sdk/default.nix b/pkgs/development/python-modules/deepgram-sdk/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "deepgram-sdk";
> +  version = "3.1.7";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  doCheck = false;

What's the issue with the tests?
