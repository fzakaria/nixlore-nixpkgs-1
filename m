From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uv: 0.4.30 -> 0.5.8
Date: Sun, 22 Dec 2024 13:52:32 +0000
Message-ID: <367280.rc1894940359@nixpkgs.nixlore.dev>
In-Reply-To: <367280.patch.00ce0dacc1ab@nixpkgs.nixlore.dev>
References: <367280@nixpkgs.nixlore.dev> <367280.patch.00ce0dacc1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367280#discussion_r1894940359
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -47,29 +38,32 @@ python3Packages.buildPythonApplication rec {
>      "uv"
>    ];
>  
> -  postInstall = ''
> +  # Tests require python3
> +  doCheck = false;

checkInputs?
