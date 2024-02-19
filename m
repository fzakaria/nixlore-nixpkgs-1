From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Mon, 19 Feb 2024 22:59:26 +0000
Message-ID: <289576.rc1495074364@nixpkgs.nixlore.dev>
In-Reply-To: <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1495074364
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]}"
> +      --prefix PATH : "${lib.makeBinPath [ apx gnome-console ]}"
> +    )
> +  '';
> +
> +  meta = {
> +    description = "A GUI frontend for Aox in GTK 4 and Libadwaita";

```suggestion
    description = "A GUI frontend for Apx in GTK 4 and Libadwaita";
```
