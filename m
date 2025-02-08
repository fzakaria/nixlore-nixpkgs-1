From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jurigged: init at 0.6.0
Date: Sat, 08 Feb 2025 17:27:15 +0000
Message-ID: <378941.rc1947909305@nixpkgs.nixlore.dev>
In-Reply-To: <378941.rc1947298150@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev> <378941.rc1947298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941#discussion_r1947909305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  pythonImportsCheck = [ "codefind" ];
> +
> +  meta = with lib; {
> +    description = "Find code objects and their referents";
> +    homepage = "https://github.com/breuleux/codefind";

Not available
