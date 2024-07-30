From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dooit: fix build, reformat
Date: Tue, 30 Jul 2024 05:26:02 +0000
Message-ID: <330518.rc1696327568@nixpkgs.nixlore.dev>
In-Reply-To: <330518.patch.8a7674c76ec9@nixpkgs.nixlore.dev>
References: <330518@nixpkgs.nixlore.dev> <330518.patch.8a7674c76ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330518#discussion_r1696327568
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -18,9 +21,7 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-GtXRzj+o+FClleh73kqelk0JrSyafZhf847lX1BiS9k=";
>    };
>  
> -  nativeBuildInputs = with python3.pkgs; [
> -    poetry-core
> -  ];
> +  nativeBuildInputs = with python3.pkgs; [ poetry-core ];

```suggestion
  build-system = with python3.pkgs; [ poetry-core ];
```
