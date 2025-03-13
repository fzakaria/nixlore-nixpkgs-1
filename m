From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 13 Mar 2025 23:12:26 +0000
Message-ID: <388735.rc1994413371@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.ac3441361a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1994413371
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      datasets
> +      huggingface_hub
> +      pandas
> +      fire
> +      tqdm
> +    ];
> +
> +  doCheck = true;

There are pytest tests are available, i believe you can enable them using 
```
nativeCheckInputs = [ pytestCheckHook];
```
