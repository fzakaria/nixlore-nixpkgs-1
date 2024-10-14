From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fabric: fix build, add pynacl to inputs
Date: Mon, 14 Oct 2024 16:19:38 +0000
Message-ID: <348552.rc1799787435@nixpkgs.nixlore.dev>
In-Reply-To: <348552.patch.e4e082bdbcc4@nixpkgs.nixlore.dev>
References: <348552@nixpkgs.nixlore.dev> <348552.patch.e4e082bdbcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348552#discussion_r1799787435
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
> @@ -32,6 +33,7 @@ buildPythonPackage rec {
>      paramiko
>      cryptography
>      decorator
> +    pynacl

`paramiko` is missing `pynacl`. This was fixed by https://github.com/NixOS/nixpkgs/commit/50d865aa192645e10064173422b394a12aecdfea during the last Python mass update (https://nixpk.gs/pr-tracker.html?pr=345326).
