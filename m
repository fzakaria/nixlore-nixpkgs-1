From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.attacut: init at 1.1.0-dev
Date: Thu, 02 May 2024 05:47:27 +0000
Message-ID: <307542.rc1587092278@nixpkgs.nixlore.dev>
In-Reply-To: <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
References: <307542@nixpkgs.nixlore.dev> <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307542#discussion_r1587092278
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attacut/default.nix b/pkgs/development/python-modules/attacut/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  pythonImportsCheck = [ "attacut" ];
> +
> +  meta = with lib; {
> +    description = "A Fast and Accurate Neural Thai Word Segmenter";
> +    homepage = "https://github.com/PyThaiNLP/attacut";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vizid ];

```suggestion
    maintainers = with maintainers; [ vizid ];
    mainProgram = "attacut-cli";
```
