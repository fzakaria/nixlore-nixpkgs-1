From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fabric: fix build, add pynacl to inputs
Date: Fri, 18 Oct 2024 18:11:19 +0000
Message-ID: <348552.rc1806856904@nixpkgs.nixlore.dev>
In-Reply-To: <348552.rc1799787435@nixpkgs.nixlore.dev>
References: <348552@nixpkgs.nixlore.dev> <348552.rc1799787435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348552#discussion_r1806856904
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
> @@ -32,6 +33,7 @@ buildPythonPackage rec {
>      paramiko
>      cryptography
>      decorator
> +    pynacl

@fabaff any idea why it is hanging and refused to get out of staging-next to main for so long?
