From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 14:28:30 +0000
Message-ID: <286496.rc1704210277@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.cb530375ad01@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.cb530375ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1704210277
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-workflow/default.nix b/pkgs/development/python-modules/pytest-workflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pytest_workflow" ];
> +
> +  meta = with lib; {
> +    description = "Configure workflow/pipeline tests using yaml files";
> +    homepage = "https://github.com/LUMC/pytest-workflow";
> +    license = licenses.agpl3Only;

```suggestion
    license = licenses.agpl3Plus;
```
see https://github.com/LUMC/pytest-workflow/blob/18eb79c3b489ab2349ffa2468e6af6d9966b100e/setup.py#L4-L7
and https://github.com/LUMC/pytest-workflow/blob/18eb79c3b489ab2349ffa2468e6af6d9966b100e/setup.py#L49
