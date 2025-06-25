From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.3 -> 7.3.1
Date: Wed, 25 Jun 2025 19:26:43 +0000
Message-ID: <419492.rc2167459712@nixpkgs.nixlore.dev>
In-Reply-To: <419492.patch.52c4b0fc03f4@nixpkgs.nixlore.dev>
References: <419492@nixpkgs.nixlore.dev> <419492.patch.52c4b0fc03f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419492#discussion_r2167459712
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

@r-ryantm @ryantm: Why does the bot make this change? It's wrong.
