From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 05:46:53 +0000
Message-ID: <340717.rc1758217122@nixpkgs.nixlore.dev>
In-Reply-To: <340717.r2302159797@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.r2302159797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758217122
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/${python.sitePackages}/
> +    cp -r gpt4all $out/${python.sitePackages}/gpt4all
> +  '';
> +
> +  pythonImportsCheck = [ "gpt4all" ];
> +
> +  meta = with lib; {
> +    description = "GPT4All: Run Local LLMs on Any Device. Python bindings";

```suggestion
    description = "Run Local LLMs on Any Device";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
