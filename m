From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.notion-client: disable http test to fix build
Date: Fri, 08 Nov 2024 09:05:21 +0000
Message-ID: <354315.rc1833972505@nixpkgs.nixlore.dev>
In-Reply-To: <354315.rc1833951349@nixpkgs.nixlore.dev>
References: <354315@nixpkgs.nixlore.dev> <354315.rc1833951349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354315#discussion_r1833972505
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notion-client/default.nix b/pkgs/development/python-modules/notion-client/default.nix
> @@ -43,6 +43,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "notion_client" ];
>  
> +  disabledTests = [
> +    "test_api_http_response_error"

I made a pr for it #354431
