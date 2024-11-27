From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: add reason for disabled checks
Date: Wed, 27 Nov 2024 22:21:09 +0000
Message-ID: <358687.rc1861300408@nixpkgs.nixlore.dev>
In-Reply-To: <358687.patch.008599f12542@nixpkgs.nixlore.dev>
References: <358687@nixpkgs.nixlore.dev> <358687.patch.008599f12542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358687#discussion_r1861300408
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
> @@ -21,15 +21,13 @@ buildPythonPackage rec {
>  
>    dependencies = [ nltk ];
>  
> -  doCheck = true;

Please add comment explaining why tests are disabled. (apparently they require network access)
