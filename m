From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.3.1 -> 7.3.2
Date: Sun, 13 Jul 2025 21:00:06 +0000
Message-ID: <424883.rc2203522100@nixpkgs.nixlore.dev>
In-Reply-To: <424883.patch.40ea5ac8795d@nixpkgs.nixlore.dev>
References: <424883@nixpkgs.nixlore.dev> <424883.patch.40ea5ac8795d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424883#discussion_r2203522100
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

@r-ryantm @ryantm: Why does the bot make this change? (It's wrong.)
