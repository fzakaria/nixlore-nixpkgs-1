From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: init at 0.5.1
Date: Thu, 18 Apr 2024 15:40:52 +0000
Message-ID: <304749.rc1570994774@nixpkgs.nixlore.dev>
In-Reply-To: <304749.patch.69deec439c0a@nixpkgs.nixlore.dev>
References: <304749@nixpkgs.nixlore.dev> <304749.patch.69deec439c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304749#discussion_r1570994774
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bkryza";
> +    repo = "clang-uml";
> +    rev = finalAttrs.version;
> +    hash = "sha256-AIWss4iIkht54WuVI1jTk3fC/w1UhelOsXMBucqWUlA=";
> +  };
> +

Please remove the duped space.
