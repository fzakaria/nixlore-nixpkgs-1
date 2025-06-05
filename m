From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.2.2 -> 7.3
Date: Thu, 05 Jun 2025 15:30:57 +0000
Message-ID: <414175.rc2129132861@nixpkgs.nixlore.dev>
In-Reply-To: <414175.rc2129115115@nixpkgs.nixlore.dev>
References: <414175@nixpkgs.nixlore.dev> <414175.rc2129115115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414175#discussion_r2129132861
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>    '';
>  
>    meta = {
> -    changelog = "https://github.com/robotframework/robotframework/blob/master/doc/releasenotes/rf-${version}.rst";
> +    changelog = "https://github.com/robotframework/robotframework/blob/master/doc/releasenotes/rf-${src.tag}.rst";

@ryantm: Are you the right person to ping for @r-ryantm's mistakes? :smile:
