From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llmx: init at 0.0.21a0
Date: Sun, 19 May 2024 18:20:44 +0000
Message-ID: <312953.rc1606080076@nixpkgs.nixlore.dev>
In-Reply-To: <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
References: <312953@nixpkgs.nixlore.dev> <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312953#discussion_r1606080076
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pyyaml
> +    setuptools
> +  ];
> +
> +  build-system = [ setuptools-scm ];
> +
> +  meta = with lib; {
> +    description = "LLMX: A library for LLM Text Generation";

```suggestion
    description = "Library for LLM Text Generation";
```

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
