From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fabric: fix build, add pynacl to inputs
Date: Sat, 19 Oct 2024 10:49:12 +0000
Message-ID: <348552.rc1807286763@nixpkgs.nixlore.dev>
In-Reply-To: <348552.rc1799787435@nixpkgs.nixlore.dev>
References: <348552@nixpkgs.nixlore.dev> <348552.rc1799787435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348552#discussion_r1807286763
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
> @@ -32,6 +33,7 @@ buildPythonPackage rec {
>      paramiko
>      cryptography
>      decorator
> +    pynacl

@takeda staging-next needs to be build by [hydra](https://hydra.nixos.org/jobset/nixpkgs/staging-next) first (and problems need to be worked out), before it can be merged. Since these are mass rebuilds, they can take a while.
