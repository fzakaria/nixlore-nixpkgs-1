From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The great python3.8 purge [1] (python == 3.5)
Date: Sat, 18 May 2024 08:12:26 +0000
Message-ID: <312552.rc1605699769@nixpkgs.nixlore.dev>
In-Reply-To: <312552.patch.1c430ea915e7@nixpkgs.nixlore.dev>
References: <312552@nixpkgs.nixlore.dev> <312552.patch.1c430ea915e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312552#discussion_r1605699769
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -12,7 +11,6 @@ buildPythonPackage rec {
>    pname = "eth-hash";
>    version = "0.5.2";
>    format = "setuptools";
> -  disabled = pythonOlder "3.5";

3.8, see https://github.com/ethereum/eth-hash/blob/main/setup.py#L57
