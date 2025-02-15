From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.robotframework: 7.2 -> 7.2.2
Date: Sat, 15 Feb 2025 10:27:32 +0000
Message-ID: <382232.rc1957084355@nixpkgs.nixlore.dev>
In-Reply-To: <382232.patch.21cd5a7ce754@nixpkgs.nixlore.dev>
References: <382232@nixpkgs.nixlore.dev> <382232.patch.21cd5a7ce754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382232#discussion_r1957084355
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

Why is this hunk here? It breaks the changelog URL (shouldn't have 'v' prefix).
