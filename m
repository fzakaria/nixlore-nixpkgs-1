From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The great python3.8 purge [1] (python == 3.5)
Date: Sat, 18 May 2024 08:11:33 +0000
Message-ID: <312552.rc1605699624@nixpkgs.nixlore.dev>
In-Reply-To: <312552.patch.1c430ea915e7@nixpkgs.nixlore.dev>
References: <312552@nixpkgs.nixlore.dev> <312552.patch.1c430ea915e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312552#discussion_r1605699624
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
> @@ -12,8 +11,6 @@ buildPythonPackage rec {
>    version = "3.3.2";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.5";

3.7, see https://github.com/Ousret/charset_normalizer/blob/master/setup.cfg#L52
