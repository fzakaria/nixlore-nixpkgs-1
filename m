From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dm-tree: 0.1.8 -> 0.1.9
Date: Fri, 31 Jan 2025 17:26:39 +0000
Message-ID: <378247.rc1937645498@nixpkgs.nixlore.dev>
In-Reply-To: <378247.rc1937334534@nixpkgs.nixlore.dev>
References: <378247@nixpkgs.nixlore.dev> <378247.rc1937334534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378247#discussion_r1937645498
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -64,7 +56,7 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> -  nativeCheckInputs = [
> +  dependencies = [

Huh weird... I created https://github.com/google-deepmind/tree/issues/127 to track. Let's link to that in a comment and proceed?
