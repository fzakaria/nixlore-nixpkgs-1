From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cynthion: init at 0.1.7
Date: Mon, 18 Nov 2024 10:01:16 +0000
Message-ID: <353392.rc1846219640@nixpkgs.nixlore.dev>
In-Reply-To: <353392.patch.ded0edc6d918@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev> <353392.patch.ded0edc6d918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392#discussion_r1846219640
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luna-soc/default.nix b/pkgs/development/python-modules/luna-soc/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "luna_soc"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/greatscottgadgets/luna-soc/releases/tag/${version}";
> +    description = "Amaranth HDL libary for building USB-capable SoC designs.";

```suggestion
    description = "Amaranth HDL library for building USB-capable SoC designs";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
