From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: install shell completion
Date: Wed, 14 Feb 2024 01:14:21 +0000
Message-ID: <288460.rc1488775881@nixpkgs.nixlore.dev>
In-Reply-To: <288460.patch.deed69c590be@nixpkgs.nixlore.dev>
References: <288460@nixpkgs.nixlore.dev> <288460.patch.deed69c590be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288460#discussion_r1488775881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -76,6 +78,14 @@ buildPythonApplication rec {
>      truststore
>    ];
>  
> +  postInstall = ''
> +    export PDM_CHECK_UPDATE=0

Shouldn't we add that to `makeWrapperArgs` anyway?
