From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Tue, 21 Nov 2023 21:57:27 +0000
Message-ID: <268588.rc1401255716@nixpkgs.nixlore.dev>
In-Reply-To: <268588.r1743204629@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.r1743204629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1401255716
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
> @@ -8,14 +8,14 @@
> [...]
> +  version = "0.16.4";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-Kvao2KcmfM99Jx4aO9kIr7wCXSoJqlESNWfX17N0ON8=";

Remove this commit.
