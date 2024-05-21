From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Tue, 21 May 2024 09:40:31 +0000
Message-ID: <311759.rc1607989562@nixpkgs.nixlore.dev>
In-Reply-To: <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1607989562
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  build-system = [ flit-core ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "esper" ];
> +
> +  meta = {
> +    description = "An ECS (Entity Component System) for Python";
> +    homepage = "https://github.com/benmoran56/esper";

```suggestion
    homepage = "https://github.com/benmoran56/esper";
    changelog = "https://github.com/benmoran56/esper/blob/${src.rev}/RELEASE_NOTES";
```
Adding the meta.changelog is useful for future updates.
