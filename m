From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.aiohttp-json-rpc: init at 0.13.3
Date: Wed, 18 Dec 2024 07:25:01 +0000
Message-ID: <295960.rc1889741742@nixpkgs.nixlore.dev>
In-Reply-To: <295960.patch.fc4305e00cff@nixpkgs.nixlore.dev>
References: <295960@nixpkgs.nixlore.dev> <295960.patch.fc4305e00cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295960#discussion_r1889741742
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-json-rpc/default.nix b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    aiohttp
> +  ];
> +
> +  pythonImportsCheck = [ "aiohttp_json_rpc" ];
> +
> +  meta = with lib; {
> +    description = "Implementation JSON-RPC 2.0 server and client using aiohttp on top of websockets transport";
> +    homepage = "https://pypi.org/project/aiohttp-json-rpc/";

The repository has been archived. Is the project feature-complete?
