From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: fix buildInputs attribute typos
Date: Thu, 12 Sep 2024 21:46:11 +0000
Message-ID: <315204.rc1757628282@nixpkgs.nixlore.dev>
In-Reply-To: <315204.patch.0dee053eb228@nixpkgs.nixlore.dev>
References: <315204@nixpkgs.nixlore.dev> <315204.patch.0dee053eb228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315204#discussion_r1757628282
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi3/default.nix b/pkgs/development/python-modules/openapi3/default.nix
> @@ -27,7 +34,20 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +    pydantic_1
> +    uvloop
> +    hypercorn
> +    starlette
> +    #fastapi

remove me
