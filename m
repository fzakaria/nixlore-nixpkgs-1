From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.7 -> 4.8.8
Date: Mon, 01 Jul 2024 22:04:02 +0000
Message-ID: <322656.rc1661583881@nixpkgs.nixlore.dev>
In-Reply-To: <322656.patch.27cda84d710e@nixpkgs.nixlore.dev>
References: <322656@nixpkgs.nixlore.dev> <322656.patch.27cda84d710e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322656#discussion_r1661583881
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -26,16 +26,16 @@
> [...]
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "devitocodes";
>      repo = "devito";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-UEj3WXRBaEOMX+wIDUjE6AP30QSSBUJHzNh3Kp/2AkE=";
> +    hash = "sha256-32q8Et7wneUi7wktJpyKGdzjdAtti5Nlr/tzWPS4SXU=";

```suggestion
    hash = "sha256-j+If/yYj85c8GpSo/fq5MfxVHQlo/4+Qh+Bn1N/9nd4=";
```
