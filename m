From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] python3Packages.plaso: init at 20240308
Date: Mon, 29 Apr 2024 13:17:55 +0000
Message-ID: <307751.rc1583075928@nixpkgs.nixlore.dev>
In-Reply-To: <307751.patch.d76ef29cb268@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev> <307751.patch.d76ef29cb268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751#discussion_r1583075928
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  disabled = pythonOlder "3.8";
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/log2timeline/acstore/releases/tag/${version}";
> +    description = "ACStore, or Attribute Container Storage, provides a stand-alone implementation to read and write attribute container storage files.";

```suggestion
    description = "A stand-alone implementation to read and write attribute container storage files";
```
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
