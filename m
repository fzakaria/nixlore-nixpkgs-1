From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: add reason for disabled checks
Date: Wed, 04 Dec 2024 06:58:13 +0000
Message-ID: <358687.rc1868814458@nixpkgs.nixlore.dev>
In-Reply-To: <358687.rc1861300408@nixpkgs.nixlore.dev>
References: <358687@nixpkgs.nixlore.dev> <358687.rc1861300408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358687#discussion_r1868814458
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -21,15 +21,13 @@ buildPythonPackage rec {
>  
>    dependencies = [ nltk ];
>  
> -  doCheck = true;

Sorry for the delay, I have added the comment on it.
I have also updated to sub version replacing #361489 

Thank you
