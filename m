From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add pyodide
Date: Mon, 03 Mar 2025 17:16:29 +0000
Message-ID: <386756.rc1977889286@nixpkgs.nixlore.dev>
In-Reply-To: <386756.rc1977757933@nixpkgs.nixlore.dev>
References: <386756@nixpkgs.nixlore.dev> <386756.rc1977757933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386756#discussion_r1977889286
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -32,6 +41,11 @@ let
>      env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
>      env.NODE_OPTIONS = "--max-old-space-size=8192";
>  
> +    preBuild = ''
> +      echo "Extracting pyodide"

The terminal text you get when building like with `nix build nixpkgs#open-webui`. Anyways I have removed it.
