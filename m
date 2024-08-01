From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Thu, 01 Aug 2024 03:35:29 +0000
Message-ID: <329403.rc1699355059@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.5daabc568f91@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.5daabc568f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1699355059
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pythonImportsCheck = [ "datalad_gooey" ];
> +
> +  meta = {
> +    description = "Graphical user interface (GUI) for DataLad";
> +    homepage = "https://github.com/datalad/datalad-gooey";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gador ];
> +    mainProgram = "datalad gooey";

```suggestion
    mainProgram = "datalad-gooey";
```
Besides this lgtm.
