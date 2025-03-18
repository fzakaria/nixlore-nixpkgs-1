From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.8.2 -> 0.9.1
Date: Tue, 18 Mar 2025 12:27:55 +0000
Message-ID: <387600.rc2000937448@nixpkgs.nixlore.dev>
In-Reply-To: <387600.rc1999297579@nixpkgs.nixlore.dev>
References: <387600@nixpkgs.nixlore.dev> <387600.rc1999297579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387600#discussion_r2000937448
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
> @@ -41,16 +42,13 @@ buildPythonPackage rec {
>      pydantic
>    ];
>  
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';

Thank you both for teaching me this, PR updated!
